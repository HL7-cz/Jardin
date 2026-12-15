Logical: JardinFoetopathologyEHDS
Parent: JardinCodedObservationEHDS
Id: JardinFoetopathologyEHDS
Title: "Jardin foetopathology examination indicator model"
Description: "Foetopathology examination indicator represented by a specialised EHDS observation. Constraints belong to the inherited observation fields, so consumers can reuse the complete logical type without inline redefinition."
* ^status = #draft
* ^experimental = false
* type = JardinDatasetObservationTypeCS#foetopathology-examination
* result.valueCodeableConcept from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
