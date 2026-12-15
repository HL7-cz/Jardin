/*
 * Run after SUSHI, from the repository root, using the same JAR as the IG build:
 * java -cp "$HOME/.fhir/tools/publisher/publisher.jar" script/CheckEHDSSnapshots.java
 *
 * Generates snapshots in memory with the Publisher's own ProfileUtilities. No
 * network access, package updates, or changes to output/qa are performed. This
 * catches duplicate/malformed expanded elements that SUSHI alone does not detect.
 */
import java.nio.file.*;
import java.util.*;
import org.hl7.fhir.r5.context.IWorkerContext.VersionResolutionRules;
import org.hl7.fhir.r5.context.SimpleWorkerContext;
import org.hl7.fhir.r5.formats.JsonParser;
import org.hl7.fhir.r5.model.*;
import org.hl7.fhir.r5.conformance.profile.ProfileUtilities;
import org.hl7.fhir.utilities.npm.NpmPackage;
import org.hl7.fhir.utilities.validation.ValidationMessage;

class CheckEHDSSnapshots {
  static SimpleWorkerContext context;
  static Map<String, StructureDefinition> local = new LinkedHashMap<>();
  static Set<String> generating = new HashSet<>();
  static List<ValidationMessage> messages = new ArrayList<>();

  static void load(Path folder, boolean isLocal) throws Exception {
    try (var files = Files.newDirectoryStream(folder, "StructureDefinition-*.json")) {
      for (Path path : files) {
        StructureDefinition definition;
        try (var input = Files.newInputStream(path)) {
          definition = (StructureDefinition) new JsonParser().parse(input);
        }
        context.cacheResource(definition);
        if (isLocal) local.put(definition.getUrl(), definition);
      }
    }
  }

  static void ensureSnapshot(StructureDefinition definition) throws Exception {
    if (definition.hasSnapshot()) return;
    if (!generating.add(definition.getUrl())) {
      throw new IllegalStateException("Circular snapshot dependency: " + definition.getUrl());
    }
    StructureDefinition base = context.fetchResource(
        StructureDefinition.class, definition.getBaseDefinition(), VersionResolutionRules.defaultRule());
    if (base == null) throw new IllegalStateException("Missing base: " + definition.getBaseDefinition());
    ensureSnapshot(base);
    for (ElementDefinition element : definition.getDifferential().getElement()) {
      for (var type : element.getType()) {
        StructureDefinition dependency = local.get(type.getCode());
        if (dependency != null && dependency != definition) ensureSnapshot(dependency);
      }
    }
    ProfileUtilities utilities = new ProfileUtilities(context, messages, null);
    utilities.generateSnapshot(base, definition, definition.getUrl(),
        "http://jardin.eu/fhir/models", definition.getName());
    generating.remove(definition.getUrl());
  }

  public static void main(String[] args) throws Exception {
    Path cache = Path.of(System.getProperty("user.home"), ".fhir", "packages");
    context = new SimpleWorkerContext.SimpleWorkerContextBuilder()
        .withDefaultParams().withAllowLoadingDuplicates(true)
        .fromPackage(NpmPackage.fromFolder(cache.resolve("hl7.fhir.r5.core#5.0.0").toString()));
    context.setCanRunWithoutTerminology(true);
    load(cache.resolve("ehds.europa.eu.models#dev/package"), false);
    load(Path.of("fsh-generated/resources"), true);

    int failures = 0;
    for (StructureDefinition definition : local.values()) {
      ensureSnapshot(definition);
      Set<String> ids = new HashSet<>();
      Set<String> paths = new HashSet<>();
      for (ElementDefinition element : definition.getSnapshot().getElement()) {
        String label = definition.getId() + ": " + element.getPath();
        if (!ids.add(element.getId())) {
          System.err.println("Duplicate element ID: " + label);
          failures++;
        }
        if (definition.getDerivation() == StructureDefinition.TypeDerivationRule.SPECIALIZATION
            && !paths.add(element.getPath())) {
          System.err.println("Duplicate specialised path: " + label);
          failures++;
        }
        if (!element.hasMin() || !element.hasMax()) {
          System.err.println("Missing cardinality: " + label);
          failures++;
        }
        if (element.getPath().contains(".") && !element.hasType() && !element.hasContentReference()) {
          System.err.println("Missing element type: " + label);
          failures++;
        }
        if (element.hasBase() && (!element.getBase().hasMin() || !element.getBase().hasMax())) {
          System.err.println("Missing base cardinality: " + label);
          failures++;
        }
        if (!element.getPath().matches("^[A-Za-z][A-Za-z0-9]{0,63}(\\.[a-z][A-Za-z0-9]{0,63}(\\[x])?)*$")) {
          System.err.println("Invalid element path (eld-20): " + label);
          failures++;
        }
        Set<String> mappings = new HashSet<>();
        for (var mapping : element.getMapping()) {
          if (!mappings.add(mapping.getIdentity())) {
            System.err.println("Duplicate mapping identity (eld-27): " + label);
            failures++;
          }
        }
      }
    }
    for (ValidationMessage message : messages) {
      if (message.getLevel().isError()) {
        System.err.println(message.summary());
        failures++;
      }
    }
    System.out.println("Checked " + local.size() + " snapshots; structural errors: " + failures);
    if (failures > 0) System.exit(1);
  }
}
