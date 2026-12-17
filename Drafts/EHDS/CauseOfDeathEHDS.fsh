Logical: JardinCauseOfDeathEHDS
Parent: EHDSCondition
Id: JardinCauseOfDeathEHDS
Title: "Jardin cause of death model"
Description: "Cause of death represented by an EHDS condition with the original Extended DataSet terminology recommendation."
* ^status = #draft
* ^experimental = false
* category ^short = "Category of cause of death"
* category ^definition = "Categorisation of the cause of death, where applicable."
* code ^binding.additional[+].purpose = #starter
* code ^binding.additional[=].valueSet = Canonical(http://hl7.org/fhir/ValueSet/condition-code)
* code ^binding.additional[=].documentation = "Extended DataSet example terminology recommendation."
