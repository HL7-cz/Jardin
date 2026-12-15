Logical: JardinGeneFindingEHDS
Parent: Base
Id: JardinGeneFindingEHDS
Title: "Jardin gene finding model"
Description: "A confirmed implicated gene and its associated variants, following ExtendedRareDiseaseDatasetRevised. EHDS has no dedicated logical model for this gene-to-variant relationship."
* ^status = #draft
* ^experimental = false
* gene 1..1 CodeableConcept "Causative gene" "Gene identified as causative or strongly implicated in the patient's disease. Repeat geneFinding for multiple genes."
* gene from RDGeneVS (required)
* variant 0..* JardinGeneVariantEHDS "Associated variant" "A distinct variant known to be associated with this gene. Do not infer this association from the position of entries in source lists."
