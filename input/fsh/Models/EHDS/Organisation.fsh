Logical: JardinOrganisationEHDS
Parent: EHDSOrganisation
Id: JardinOrganisationEHDS
Title: "Jardin organisation model"
Description: "EHDS organisation with an optional original Organization reference for lossless migration from the Extended DataSet."
* ^status = #draft
* ^experimental = false
* sourceReference 0..1 Reference(Organization) "Original organisation reference" "Original reference when the source provides an Organization reference rather than structured organisation details. Populate EHDS identifier, name and other details whenever available."

