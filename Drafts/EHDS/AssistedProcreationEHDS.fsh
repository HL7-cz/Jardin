Logical: JardinAssistedProcreationEHDS
Parent: JardinCodedObservationEHDS
Id: JardinAssistedProcreationEHDS
Title: "Jardin medically assisted procreation model"
Description: "Medically assisted procreation represented by a specialised EHDS observation. Constraints belong to the inherited observation fields, so consumers can reuse the complete logical type without inline redefinition."
* ^status = #draft
* ^experimental = false
* type = JardinDatasetObservationTypeCS#assisted-procreation
* result.valueCodeableConcept from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
