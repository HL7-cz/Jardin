Logical: JardinMultiplePregnancyEHDS
Parent: JardinCodedObservationEHDS
Id: JardinMultiplePregnancyEHDS
Title: "Jardin multiple pregnancy observation model"
Description: "Multiple pregnancy observation represented by a specialised EHDS observation. Constraints belong to the inherited observation fields, so consumers can reuse the complete logical type without inline redefinition."
* ^status = #draft
* ^experimental = false
* type = JardinDatasetObservationTypeCS#multiple-pregnancy
* result.valueCodeableConcept from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
