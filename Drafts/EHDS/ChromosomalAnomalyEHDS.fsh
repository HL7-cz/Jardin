Logical: JardinChromosomalAnomalyEHDS
Parent: JardinCodedObservationEHDS
Id: JardinChromosomalAnomalyEHDS
Title: "Jardin chromosomal anomaly model"
Description: "Chromosomal anomaly represented by a specialised EHDS observation. Constraints belong to the inherited observation fields, so consumers can reuse the complete logical type without inline redefinition."
* ^status = #draft
* ^experimental = false
* type = JardinDatasetObservationTypeCS#chromosomal-anomaly
* result.valueCodeableConcept ^binding.additional[+].purpose = #preferred
* result.valueCodeableConcept ^binding.additional[=].valueSet = Canonical(RDChromosomeVS)
* result.valueCodeableConcept ^binding.additional[=].documentation = "Extended DataSet preferred terminology recommendation."
