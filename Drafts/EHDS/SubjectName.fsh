Logical: JardinSubjectNameEHDS
Parent: EHDSHumanName
Id: JardinSubjectNameEHDS
Title: "Jardin dataset subject name model"
Description: "EHDS human name with the birth surname needed by the Extended DataSet. Unlike JardinPatientName, this model permits absence of a birth surname for a foetus. The dataset requires a birth surname for a known born patient."
* ^status = #draft
* ^experimental = false
* birthSurname 0..1 string "Legal surname at birth" "Legal surname at birth. Not applicable to a foetus."
* family ^short = "Current surname"
* family ^definition = "Current family name or surname, if different from the legal surname at birth. Used for patient contact and correspondence."
// EHDS family and given cardinalities are inherited unchanged (0..*).

