"""Check complete source coverage and resolve mapped paths through EHDS inheritance.

Run after `sushi .`. Uses the same local FHIR package cache as SUSHI, without network
access or extra Python dependencies. This is a structure/traceability check, not an
instance validator or a replacement for the IG Publisher.
"""

import copy
import csv
import json
import re
from collections import Counter
from functools import lru_cache
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
CACHE = Path.home() / ".fhir" / "packages"
DEFINITIONS = {}


def load_definitions(folder):
    for path in folder.glob("StructureDefinition-*.json"):
        resource = json.loads(path.read_text())
        DEFINITIONS[resource["url"]] = resource


def merge_node(base, override):
    result = copy.deepcopy(base)
    result["element"].update(copy.deepcopy(override["element"]))
    for name, child in override["children"].items():
        if name in result["children"]:
            result["children"][name] = merge_node(result["children"][name], child)
        else:
            result["children"][name] = copy.deepcopy(child)
    return result


def empty_node():
    return {"element": {}, "children": {}}


@lru_cache(maxsize=None)
def model_tree(url):
    definition = DEFINITIONS[url]
    if "snapshot" in definition:
        tree = empty_node()
        elements = definition["snapshot"]["element"]
    else:
        parent = definition.get("baseDefinition")
        tree = copy.deepcopy(model_tree(parent)) if parent else empty_node()
        elements = definition["differential"]["element"]
    for element in elements:
        node = tree
        for segment in element["path"].split(".")[1:]:
            node = node["children"].setdefault(segment, empty_node())
        node["element"].update(element)
    return tree


def expand(node):
    types = node["element"].get("type", [])
    if len(types) == 1:
        code = types[0]["code"]
        url = code if ":" in code else "http://hl7.org/fhir/StructureDefinition/" + code
        if url in DEFINITIONS:
            return merge_node(model_tree(url), node)
    return node


def resolve(path, tree):
    node = tree
    for segment in path.split("."):
        node = expand(node)
        if segment in node["children"]:
            node = node["children"][segment]
            continue
        # FSH typed choices such as valueCodeableConcept resolve to value[x].
        candidates = []
        for name, child in node["children"].items():
            if not name.endswith("[x]"):
                continue
            prefix = name[:-3]
            for value_type in child["element"].get("type", []):
                code = value_type["code"].rsplit("/", 1)[-1]
                if segment == prefix + code[0].upper() + code[1:]:
                    candidates.append(child)
        assert len(candidates) == 1, f"Unresolved or ambiguous path: {path} at {segment}"
        node = candidates[0]
    assert node["element"].get("type"), f"Mapping-only element without a real type: {path}"
    return node["element"]


def main():
    load_definitions(CACHE / "hl7.fhir.r5.core#5.0.0" / "package")
    load_definitions(CACHE / "ehds.europa.eu.models#dev" / "package")
    load_definitions(ROOT / "fsh-generated" / "resources")
    source = (ROOT / "input/fsh/Models/ExtendedRareDiseaseDataset.fsh").read_text()
    source_paths = re.findall(r'^\* (\S+) \d+\.\.[*\d]+ .+? "', source, re.MULTILINE)
    with (ROOT / "mappings/ExtendedDataDiseaseDataset-EHDS.csv").open() as handle:
        rows = list(csv.DictReader(handle))
    counts = Counter(row["source_path"] for row in rows)
    assert set(counts) == set(source_paths), "Missing or unexpected source elements in mapping"
    assert all(count == 1 for count in counts.values()), "Duplicate source mapping"

    url = "http://jardin.eu/fhir/models/StructureDefinition/ExtendedDataDiseaseDatasetEHDS"
    tree = model_tree(url)
    exported_mappings = []
    for element in DEFINITIONS[url]["differential"]["element"]:
        mappings = element.get("mapping", [])
        assert len({item["identity"] for item in mappings}) == len(mappings), element["path"]
        for item in mappings:
            if item["identity"] != "extended-dataset":
                continue
            for entry in item["map"].splitlines():
                source_path, target_path = entry.rsplit(" | ", 1)[-1].split(" -> ")
                exported_mappings.append(source_path)
                assert any(row["source_path"] == source_path and row["target_path"] == target_path for row in rows), entry
    assert Counter(exported_mappings) == counts, "FHIR export and CSV provenance disagree"
    for row in rows:
        resolve(row["target_path"], tree)

    for path in ("header.subject.name.family", "header.subject.name.given"):
        element = resolve(path, tree)
        assert (element["min"], element["max"]) == (0, "*"), path
    for path in (
        "header.subject.dateOfBirth", "header.subject.countryOfBirth",
        "header.subject.cityOfBirth", "header.subject.sexAtBirth",
        "header.subject.name.birthSurname",
    ):
        assert resolve(path, tree)["min"] == 0, f"Birth-specific field required for foetus: {path}"
    assert resolve("treatments.dosageInstructions.sourceDosage", tree)["type"] == [{"code": "Dosage"}]
    assert resolve("carePathway.namesOfTreatingPhysicians.sourceReference", tree)["type"][0]["code"] == "Reference"
    # Independent source strings must not overwrite one another.
    assert resolve("rdDiagnosis.diseaseName", tree)["type"] == [{"code": "string"}]
    assert resolve("rdDiagnosis.code.text", tree)["type"] == [{"code": "string"}]
    dob = resolve("header.subject.dateOfBirth", tree)
    assert {"url": "http://jardin.eu/fhir/models/StructureDefinition/data-use", "valueCode": "secondary"} in dob["extension"]
    # The original weaker recommendations must survive the required EHDS binding.
    for path, purpose in (
        ("familyAntecedents.otherFamilialAntecedentsDetails.code", "extensible"),
    ):
        binding = resolve(path, tree)["binding"]
        assert any(item["purpose"] == purpose for item in binding["additional"]), path
    # Keep Revised's grouping, cardinalities and variant-level allelic state.
    revised = model_tree("http://jardin.eu/fhir/models/StructureDefinition/ExtendedRareDiseaseDatasetRevised")
    prefix = "rdDiagnosis.geneticInformation"
    for suffix in ("", ".geneFinding", ".geneFinding.gene", ".geneFinding.variant",
                   ".geneFinding.variant.hgvs", ".geneFinding.variant.allelicState", ".chromosomalAnomaly"):
        path = prefix + suffix
        actual, expected = resolve(path, tree), resolve(path, revised)
        assert (actual["min"], actual["max"]) == (expected["min"], expected["max"]), path
    for suffix in (".geneFinding.gene", ".geneFinding.variant.hgvs", ".geneFinding.variant.allelicState"):
        path = prefix + suffix
        assert resolve(path, tree)["binding"] == resolve(path, revised)["binding"], path
    assert resolve(prefix + ".unassignedVariant.hgvs", tree)["min"] == 1
    deceased = resolve("header.subject.deceased[x]", tree)
    assert (deceased["min"], deceased["max"]) == (0, "1")
    assert {item["code"] for item in deceased["type"]} == {"boolean", "dateTime"}
    assert resolve("header.subject.lostToFollowUp", tree)["type"] == [{"code": "boolean"}]
    assert "vitalStatus" not in tree["children"], "Duplicate vital status block"
    resolve("deathInformation.causeOfDeath.code", tree)
    condition = model_tree("http://jardin.eu/fhir/models/StructureDefinition/JardinRareDiseaseConditionEHDS")
    assert not {"causativeGene", "geneVariant", "chromosomalAnomaly"}.intersection(condition["children"])
    print(f"Verified {len(rows)} mapped source elements, including {sum('.' in p for p in counts)} leaves.")
    print("Resolved all target paths through inheritance; verified EHDS name cardinalities, foetal applicability,")
    print("source dosage/reference preservation, independent diagnosis strings, secondary use and additional bindings.")
    print("Verified Revised genetics grouping, cardinalities and bindings; unassigned source variants remain representable.")


if __name__ == "__main__":
    main()
