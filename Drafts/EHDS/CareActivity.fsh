Logical: JardinCareActivityEHDS
Parent: EHDSEncounter
Id: JardinCareActivityEHDS
Title: "Jardin rare disease care activity model"
Description: "EHDS encounter with the specific context, objectives and responsible professional captured by the Extended DataSet."
* ^status = #draft
* ^experimental = false
* period.start 1..1
* period.start ^comment = "Date when the rare disease care activity was performed; date precision is sufficient. Do not use the resource authoring date as a substitute."
* serviceProvider only JardinOrganisationEHDS
* contextOfRdCare 0..1 CodeableConcept "Context of rare disease care" "Specific context such as consultation, MDT or CPMS. This is not identical to the EHDS encounter class, which remains a separate inherited element."
* contextOfRdCare from RDCareContextVS (required)
* objectivesOfRdCare 0..1 CodeableConcept "Objectives of rare disease care" "Clinical goals of this care activity. These are distinct from the clinical reason for an encounter."
* objectivesOfRdCare from RDCareObjectiveVS (preferred)
* provider 0..1 JardinHealthProfessionalEHDS "Responsible care professional" "Professional who delivered or was responsible for this care activity. Identifier and occupation are kept together."
// Preserve the inherited EHDS binding; the source preferred binding is additional.
* provider.professionalRole.role ^binding.additional[+].purpose = #preferred
* provider.professionalRole.role ^binding.additional[=].valueSet = Canonical(RDOccupationVS)
* provider.professionalRole.role ^binding.additional[=].documentation = "Extended DataSet preferred terminology recommendation."

