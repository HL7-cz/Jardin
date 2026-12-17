Logical: JardinDisabilityEHDS
Parent: JardinCodedObservationEHDS
Id: JardinDisabilityEHDS
Title: "Jardin disability model"
Description: "Disability represented by a specialised EHDS observation. Constraints belong to the inherited observation fields, so consumers can reuse the complete logical type without inline redefinition."
* ^status = #draft
* ^experimental = false
* type = JardinDatasetObservationTypeCS#disabilities
* result.valueCodeableConcept ^binding.additional[+].purpose = #preferred
* result.valueCodeableConcept ^binding.additional[=].valueSet = Canonical(RDDisabilityVS)
* result.valueCodeableConcept ^binding.additional[=].documentation = "Extended DataSet preferred terminology recommendation."
