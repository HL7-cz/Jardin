Logical: JardinGeneticInformationEHDS
Parent: Base
Id: JardinGeneticInformationEHDS
Title: "Jardin genetic information model"
Description: "Confirmed genetic findings grouped as in ExtendedRareDiseaseDatasetRevised, with independent chromosomal findings represented by EHDS observations. Original flat variant lists can be retained without inventing gene associations."
* ^status = #draft
* ^experimental = false
* geneFinding 0..* JardinGeneFindingEHDS "Gene finding" "A confirmed implicated gene and its associated variants, when known."
* chromosomalAnomaly 0..* JardinChromosomalAnomalyEHDS "Chromosomal anomaly" "Confirmed structural or numerical chromosome abnormalities relevant to the rare disease. These findings do not require a gene finding."
* unassignedVariant 0..* JardinGeneVariantEHDS "Variant without a known gene association" "Preserves a confirmed variant from the original flat Extended DataSet when its association to a gene is unknown. Use geneFinding.variant whenever the association is known. Do not pair source gene and variant lists by their order."
* obeys jardin-ehds-genetic-content

Invariant: jardin-ehds-genetic-content
Description: "Genetic information contains at least one gene finding, chromosomal anomaly or source variant without a known gene association."
Severity: #error
Expression: "geneFinding.exists() or chromosomalAnomaly.exists() or unassignedVariant.exists()"
