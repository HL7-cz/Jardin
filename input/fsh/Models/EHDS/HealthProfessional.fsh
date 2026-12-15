Logical: JardinHealthProfessionalEHDS
Parent: EHDSHealthProfessional
Id: JardinHealthProfessionalEHDS
Title: "Jardin health professional model"
Description: "EHDS health professional with an optional original Practitioner reference for lossless migration from the Extended DataSet."
* ^status = #draft
* ^experimental = false
* sourceReference 0..1 Reference(Practitioner) "Original practitioner reference" "Original reference when the source provides a Practitioner reference rather than the professional's structured details. Populate EHDS identifier, name and professionalRole whenever those details are available."

