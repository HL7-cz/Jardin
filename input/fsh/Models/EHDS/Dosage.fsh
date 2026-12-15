Logical: JardinDosageEHDS
Parent: EHDSDosage
Id: JardinDosageEHDS
Title: "Jardin dosage model"
Description: "EHDS dosage instructions with the ability to retain the complete source FHIR Dosage."
* ^status = #draft
* ^experimental = false
* sourceDosage 0..1 Dosage "Original dosage instructions" "Preserves the original Extended DataSet posology, including attributes with no exact EHDSDosage equivalent, such as patientInstruction, asNeededFor, maxDosePerPeriod or a full FHIR Timing. Represent equivalent content in the inherited structured EHDS fields when possible. Do not discard unsupported source attributes. If both representations are supplied, they describe the same regimen."

