Logical: JardinClinicalManifestationEHDS
Parent: EHDSCondition
Id: JardinClinicalManifestationEHDS
Title: "Jardin clinical manifestation model"
Description: "Clinical manifestation represented by an EHDS condition with the original Extended DataSet terminology recommendation."
* ^status = #draft
* ^experimental = false
* code ^binding.additional[+].purpose = #preferred
* code ^binding.additional[=].valueSet = Canonical(RDManifestationVS)
* code ^binding.additional[=].documentation = "Extended DataSet preferred terminology recommendation."
