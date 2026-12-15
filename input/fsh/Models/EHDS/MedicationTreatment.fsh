Logical: JardinMedicationTreatmentEHDS
Parent: EHDSMedicationUse
Id: JardinMedicationTreatmentEHDS
Title: "Jardin medication treatment model"
Description: "EHDS medication use and dosage with the associated non-drug intervention from the Extended DataSet."
* ^status = #draft
* ^experimental = false
* medication.classification 1..*
* medication.classification from RDMedicationVS (required)
* medication.classification ^comment = "The source RDMedicationVS consists of ATC codes, so the medicinalTreatmentProduct code is represented as an EHDS medication classification. Actual product codes and identifiers belong in medication.identifyingCode[x]."
* dosageInstructions only JardinDosageEHDS
* interventions 0..1 EHDSProcedure "Non-drug intervention" "Non-drug treatment or procedure associated with this treatment episode, such as surgery or physiotherapy."
// Preserve the inherited EHDS binding; the source preferred binding is additional.
* interventions.code ^binding.additional[+].purpose = #preferred
* interventions.code ^binding.additional[=].valueSet = Canonical(RDInterventionVS)
* interventions.code ^binding.additional[=].documentation = "Extended DataSet preferred terminology recommendation."

