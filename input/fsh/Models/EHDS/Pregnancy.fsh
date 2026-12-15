Logical: JardinPregnancyEHDS
Parent: EHDSPregnancyHistory
Id: JardinPregnancyEHDS
Title: "Jardin pregnancy model"
Description: "EHDS pregnancy history with the pregnancy start date and multiplicity from the foetal Extended DataSet."
* ^status = #draft
* ^experimental = false
* header.subject ^comment = "The subject of this pregnancy history is the mother identified in foetalDataElements.mother. The subject of the enclosing rare disease dataset is the foetus. Do not copy the foetus into this maternal subject."
* startDate 1..1 date "Start date of pregnancy" "Start date of pregnancy or conception. Partial dates may be used when day or month is unknown."
* multiplePregnancy 1..1 CodeableConcept "Multiple pregnancy" "Whether the pregnancy involves more than one foetus. Complete a separate rare disease dataset for each affected foetus."
* multiplePregnancy from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
