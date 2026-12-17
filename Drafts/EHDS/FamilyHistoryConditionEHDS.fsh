Logical: JardinFamilyHistoryConditionEHDS
Parent: EHDSCondition
Id: JardinFamilyHistoryConditionEHDS
Title: "Jardin family history condition model"
Description: "Family history condition represented by an EHDS condition with the original Extended DataSet terminology recommendation."
* ^status = #draft
* ^experimental = false
* code ^binding.additional[+].purpose = #extensible
* code ^binding.additional[=].valueSet = Canonical(RDFamilyConditionVS)
* code ^binding.additional[=].documentation = "Extended DataSet extensible terminology recommendation."
