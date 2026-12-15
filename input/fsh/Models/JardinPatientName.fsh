Logical: JardinPatientName
Parent: EHDSHumanName
Id: JardinPatientName
Title: "Jardin patient name"
Description: "Patient name for the Jardin rare disease dataset, based on the EHDS human name model."
* ^status = #draft
* ^experimental = false

// Extended DataSet, Ex.3.1 (Excel row 9).
* birthSurname 1..1 string "Legal surname at birth" "Legal surname at birth."

// Extended DataSet currentSurname (Ex.3.2, Excel row 10) is represented by family.
* family ^short = "Current surname"
* family ^definition = "Current family name / surname if different from the legal surname at birth. To be used for patient contact and correspondence."

// Extended DataSet firstName (Ex.3.3) is represented by the inherited given element.
