// Source: Extended DataSet, Excel rows 2-96. FHIR R5.
// Group cardinalities and missing types are proposals; see review notes.
Logical: ExtendedRareDiseaseDatasetRevised
Parent: Base
Id: ExtendedRareDiseaseDatasetRevised
Title: "Revised extended dataset for rare disease registration"
Description: "Revised logical information model derived from the Extended DataSet worksheet."
* ^status = #draft
* ^experimental = false
* ^version = "0.3.0"

// Ex.0 | Excel row 2 | Consent
* consent 1..1 Base "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care." "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care."

// Ex.0.1. | Excel row 3 | Data Reuse
* consent.dataReuse 1..1 CodeableConcept "Patient's objection for data reuse" "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care."
* consent.dataReuse ^comment = "As per the implementation guidelines of the upcoming European Health Data Space (EHDS) – a Europe wide regulation that will enter into force in all European Member Space – consent will follow an opt-out model. If this is not the model currently employed in your health service or national policy, adhering to your local protocols is acceptable until the adoption of the EHDS. Obtaining informed consent, whether it be opt-in or opt-out, remains, however, a mandatory component of this dataset."
* consent.dataReuse from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.1 | Excel row 4 | Patient Identification
* patientIdentification 1..1 Base "A unique patient identifier (alphanumerical) used to unambiguously identify the patient within the local health system, ideally in the form of a National Patient Identifier. This identifier is intended for primary use (i.e., patient care) and serves to link care activities across healthcare providers." "A unique patient identifier (alphanumerical) used to unambiguously identify the patient within the local health system, ideally in the form of a National Patient Identifier. This identifier is intended for primary use (i.e., patient care) and serves to link care activities across healthcare providers."
* patientIdentification ^comment = "For secondary data use, the patient will be deidentified via an anonymisation or pseudonymisation process as per national / institutional guidelines."

// Ex.1.1. | Excel row 5 | Identifier
* patientIdentification.identifier 1..* Identifier "Subject identifier" "Stable identifier of the born patient or foetus who is the subject of this record. For a foetus, use an independently assigned identifier, not the mother identifier."
* patientIdentification.identifier.system 1..1
* patientIdentification.identifier.value 1..1
* patientIdentification.identifier ^comment = "For secondary data use, the patient will be deidentified via an anonymisation or pseudonymisation process as per national / institutional guidelines."

// Ex.2.1 | Excel row 7 | Foetal Status
* patientIdentification.foetalStatus 1..1 CodeableConcept "An element that acts as a flag to indicate that the case concerns a foetus (rather than a born person)." "A foetal pathology signifies that foetal specific data elements are to be captured as part of this dataset"
* patientIdentification.foetalStatus ^comment = "If answering ‘Yes’ to this question, the Foetus specific set of questions (Section 2b) should be completed instead of the proceeding questions under the title ‘Personal Information) (Section 2a)."
* patientIdentification.foetalStatus from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.3 | Excel row 8 | Personal Information
* personalInformation 0..1 Base "Personal Information" "Personal Information"

// Ex.3.1 | Excel row 9 | Birth Surname
* personalInformation.birthSurname 1..1 string "Legal surname at birth." "Legal surname at birth."
* personalInformation.birthSurname ^comment = "Applicable when Foetus is not Yes (personal information branch).\n"

// Ex.3.2 | Excel row 10 | Current Surname
* personalInformation.currentSurname 0..1 string "Current family name / surname if different from Patronymic Name" "Note: To be used for patient contact and correspondence."
* personalInformation.currentSurname ^comment = "Applicable when Foetus is not Yes (personal information branch).\n"

// Ex.3.3 | Excel row 11 | First Name
* personalInformation.firstName 0..* string "The patient’s given name" "The patient’s given name as listed on their birth certificate or legal identification."
* personalInformation.firstName ^comment = "Applicable when Foetus is not Yes (personal information branch).\n"

// Ex.3.4 | Excel row 12 | Date Of Birth
* personalInformation.dateOfBirth 0..1 date "Dato of birth of the patient" "Calendar date of when the patient was born (DD-MM-YYYY) as registered on their birth certificate. If unknown, you have the possibility to indicate this."
* personalInformation.dateOfBirth ^comment = "Applicable when Foetus is not Yes (personal information branch).\n"
* personalInformation.dateOfBirth ^extension[$data-use][0].valueCode = #secondary

// Ex.3.5 | Excel row 13 | Sex At Birth
* personalInformation.sexAtBirth 1..1 CodeableConcept "Sex at birth" "Sex of the patient as designated on their birth certificate.\n•\tMale indicates that the patient is of the male sex\n•\tFemale indicates that the patient is of the female sex\n•\tIndeterminate indicates that the sex of the patient unknown."
* personalInformation.sexAtBirth ^comment = "Applicable when Foetus is not Yes (personal information branch).\n"
* personalInformation.sexAtBirth from http://hl7.org/fhir/ValueSet/administrative-gender (required)

// Ex.3.6 | Excel row 14 | Country Of Birth
* personalInformation.countryOfBirth 0..1 CodeableConcept "Country in which the patient was born" "Country in which the patient was born.\nThis information helps to advance demographic and population studies."
* personalInformation.countryOfBirth ^comment = "Applicable when Foetus is not Yes (personal information branch).\nFor cases in which the origin of the patient is unknown (for example refugees, adopted children, mentally incompetent patients with no available past history), the option ‘Unknown’ can be selected."
* personalInformation.countryOfBirth from http://hl7.org/fhir/ValueSet/country (extensible)

// Ex.3.7 | Excel row 15 | City Of Birth
* personalInformation.cityOfBirth 0..1 string "City in which the patient was born" "This information helps to advance demographic and population studies."
* personalInformation.cityOfBirth ^comment = "Applicable when Foetus is not Yes (personal information branch).\n"

// Ex.4 | Excel row 16 | Demographic Information
* demographicInformation 0..1 Base "Demographic Information" "Demographic Information"

// Ex.4.1 | Excel row 17 | Country of Residence
* demographicInformation.countryOfResidence 1..1 CodeableConcept "Country in which the patient resides" "Important for both primary data and care purposes (such as patient correspondence and coordination of care), as well as for secondary purposes (such as socioeconomic and epidemiological studies, public health metrics pertaining to access of care etc.)"
* demographicInformation.countryOfResidence from http://hl7.org/fhir/ValueSet/country (required)

// Ex.4.2 | Excel row 18 | City of residence
* demographicInformation.cityOfResidence 1..1 string "City in which the patient resides" "Important for both primary data and care purposes (such as patient correspondence and coordination of care), as well as for secondary purposes (such as socioeconomic and epidemiological studies, public health metrics pertaining to access of care etc.) "

// Ex.5 | Excel row 19 | RD Diagnosis
* rdDiagnosis 0..* Base "Clinical diagnosis of patient" "Clinical diagnosis of patient"

// Ex.5.1 | Excel row 20 | Disease Code
* rdDiagnosis.diseaseCode 1..1 CodeableConcept "Clinical diagnosis of patient, as per the Orphanet nomenclature of rare diseases." "When the condition is not available in the Orphanet nomenclature, it is recommended to:\n•\tUse broad / group codes and one of the non-confirmed diagnosis assertion statuses (see below)\n•\tFill in the genetic information group if the mutated gene has been identified.\n\nIn the case of a rare disorder for which all reasonable efforts have been done by rare diseases experts to determine a diagnosis as per the state of the art and available diagnostic capabilities, but for which this process did not conclude on a clinically known concept, the ORPHAcode ORPHA:616874 may be considered (Rare disorder without a determined diagnosis after full investigation)."
* rdDiagnosis.diseaseCode ^comment = "It is recommended that rare diseases are coded at the lowest (most granular) ORPHAcode available, including subtypes of disorders.\nWhen the condition is not available in the Orphanet nomenclature, it is recommended to:\nUse broad / group codes and one of the non-confirmed diagnosis assertion statuses (see below)\nFill in the genetic information group if the mutated gene has been identified.\nIn the case of a rare disorder for which all reasonable efforts have been done by rare diseases experts to determine a diagnosis as per the state of the art and available diagnostic capabilities, but for which this process did not conclude on a clinically known concept, the ORPHAcode ORPHA:616874 may be considered (Rare disorder without a determined diagnosis after full investigation).\nUnder certain conditions, more than one ORPHAcode is allowed. For further information on these specific use-cases, please consult the OD4RD Wiki on Good practice guidelines on Orphanet Nomenclature.\nThis guideline is consistent with that of the EHDS, in that rare diseases should be coded with an ORPHAcode. Depending on the coding mechanism employed by your service, for example delayed transcoding from a generic coding system such as the ICD, this protocol can be maintained as long as the patient is also assigned an ORPHAcode for their rare disease diagnosis."
* rdDiagnosis.diseaseCode from RDOrphaVS (required)

// Ex.5.2 | Excel row 21 | Disease Name
* rdDiagnosis.diseaseName 1..1 string "Disease name" "Clinical diagnosis of patient. The human-readable disease or disorder name corresponding to the disease code."

// Ex.5.3 | Excel row 22 | Diagnosis assertion status
* rdDiagnosis.diagnosisAssertionStatus 0..1 CodeableConcept "Diagnosis assertion status" "Current state of the diagnostic process\nUnconfirmed: There is not sufficient diagnostic and/or clinical evidence to treat this as a confirmed condition.\nProvisional: This is a tentative diagnosis - a candidate that is still under consideration\nConfirmed: the diagnosis has been confirmed by a method in the proceeding data element (Method for diagnostic confirmation). There is sufficient diagnostic and/or clinical evidence to treat this as a confirmed condition.\nRefuted: This condition has been ruled out by subsequent diagnostic and clinical evidence.\nEntered in error: The statement was entered in error and is not valid.\nUndetermined Diagnosis: Note – if the diagnosis in unknown or undetermined and meets the criteria for ORPHAcode ORPHA:616874 as described above, this code is to be used as a 'Confirmed’ diagnosis which is to be later ‘Refuted’ should the diagnostic status evolve.\nConfirmed Diagnosis: Of note, only a Rare Disease Centre can confirm a diagnosis. If a diagnosis has been made at a non-expert centre, this can be marked as a provisional diagnosis until confirmed by a Rare Disease Centre."
* rdDiagnosis.diagnosisAssertionStatus ^comment = "And EHDSCondition.assertedDate"
* rdDiagnosis.diagnosisAssertionStatus from RDVerificationVS (required)

// Ex.5.4 | Excel row 23 | Method for diagnosis confirmation
* rdDiagnosis.methodForDiagnosisConfirmation 0..* CodeableConcept "What diagnostic method was used to confirm the diagnosis" "What diagnostic method was used to confirm the diagnosis ."
* rdDiagnosis.methodForDiagnosisConfirmation ^comment = "It should only be used if the ‘Confirmed’ value was selected in the Diagnosis Assertion Status\nClinical: the diagnosis is based on the symptoms and signs manifested by the patient that encompass their general condition.\nGenetic testing: diagnosis via any molecular biology or cytogenetic examination to detect abnormalities in genetic material (chromosomes, genes, etc.).\nBiochemical:  diagnosis via the analysis of the chemical parameters of blood, urine, secretions, or other biochemical samples etc.\nBiological: diagnosis via any other biological examination not related to genetic testing or biochemistry.\nImaging: diagnosis via any visual presentation of the structures or functions of organs or bodily tissues, e.g., radiological examinations.\nFunctional exploration: diagnosis via an examination that assesses how an organ performs its function. Includes measurement of physiological and metabolic responses to physical and chemical stimuli (e.g., EMG, ECG, etc).\nPathological Anatomy: analysis of cells or tissues; includes microscopy (histology, biopsies) and ultramicroscopy.\nOther: any other examination that cannot be classified under the diagnostic confirmation methods listed above. To be specified in the text field."
* rdDiagnosis.methodForDiagnosisConfirmation from RDDiagnosticMethodVS (extensible)

* rdDiagnosis.geneticInformation 0..1 Base "Genetic information" "Confirmed genetic findings implicated in this rare disease."
* rdDiagnosis.geneticInformation.geneFinding 0..* Base "Gene finding" "A confirmed implicated gene and its associated variants, when known."
// Ex.5.5 | Excel row 24 | CausativeGene
* rdDiagnosis.geneticInformation.geneFinding.gene 1..1 CodeableConcept "Causative gene" "Gene(s) identified as causative or strongly implicated in the patient’s disease. This information is important to understand disease aetiology and potential eligibility for gene-targeted therapies or trials."
* rdDiagnosis.geneticInformation.geneFinding.gene ^comment = "This data elements refers only to confirmed implicated genes (not suspected). More than one gene is allowed to be entered."
* rdDiagnosis.geneticInformation.geneFinding.gene from RDGeneVS (required)

* rdDiagnosis.geneticInformation.geneFinding.variant 0..* Base "Variant" "A distinct variant associated with this gene. Multiple HGVS expressions may represent the same variant at different sequence levels."
// Ex.5.6 | Excel row 25 | GeneVariant
* rdDiagnosis.geneticInformation.geneFinding.variant.hgvs 1..* CodeableConcept "Gene variant (if relevant)" "Specific genetic variant(s) or mutations implicated in patient’s clinical presentation. Understanding the exact variant enhances disease interpretation and can better refine subsequent clinical action."
* rdDiagnosis.geneticInformation.geneFinding.variant.hgvs ^comment = "This data elements refers only to confirmed implicated genes (not suspected). More than one gene is allowed to be entered.\nIf a pathogenic variant is identified, it should be stated whether this is mono- or heterozygous."
* rdDiagnosis.geneticInformation.geneFinding.variant.hgvs from RDVariantVS (preferred)

* rdDiagnosis.geneticInformation.geneFinding.variant.allelicState 0..1 CodeableConcept "Allelic state" "Observed allelic state of this variant, when known."
* rdDiagnosis.geneticInformation.geneFinding.variant.allelicState from http://loinc.org/vs/LL381-5 (extensible)

// Ex.5.7 | Excel row 26 | ChromosomalAnomaly
* rdDiagnosis.geneticInformation.chromosomalAnomaly 0..* CodeableConcept "Chromosomal anomaly (if relevant)" "Structural or numerical abnormalities of chromosomes as identified in the patient’s diagnostic process (as relevant to their RD). This data element serves to register whether the patient’s presentation has an underlying chromosomal basis."
* rdDiagnosis.geneticInformation.chromosomalAnomaly ^comment = "This data elements refers only to confirmed implicated chromosomes (not suspected). More than one chromosome is allowed to be entered."
* rdDiagnosis.geneticInformation.chromosomalAnomaly from RDChromosomeVS (preferred)

// Ex.6 | Excel row 27 | DiseaseHistory
* diseaseHistory 1..1 Base "DiseaseHistory" "DiseaseHistory"

// Ex.6.1 | Excel row 28 | Age at Diagnosis
* diseaseHistory.ageAtDiagnosis 1..1 CodeableConcept "Age at Diagnosis" "Time in the patient's life at which the clinical diagnosis of the rare disease was made. The following three options are possible:\nAntenatal: clinical diagnosis was made before birth.\nAt birth: clinical diagnosis was made shortly after birth (between 0 and 1 month of age).\nPostnatal: clinical diagnosis was made more than one month after birth."
* diseaseHistory.ageAtDiagnosis from RDAgePeriodVS (required)

// Ex.6.2 | Excel row 29 | Date of Diagnosis
* diseaseHistory.dateOfDiagnosis 1..1 date "Date of Diagnosis" "Calendar date when the diagnosis was first recorded/confirmed."
* diseaseHistory.dateOfDiagnosis ^comment = "If the exact date is unknown, the month and year are sufficient."

// Ex.6.3 | Excel row 30 | Age at First Clinical Manifestations
* diseaseHistory.ageAtFirstClinicalManifestations 1..1 CodeableConcept "Age at First Clinical Manifestations" "Time in the patient's life at which the patient or clinician first noted clinical symptoms or signs attributable to the disease.\nSymptoms are the subjective qualities that indicate the abnormality or disease. They are perceived by the patient. Examples of symptoms include pain and nausea.\nSigns are objective and can be identified by persons other than the affected individual, such as physicians, nurses, and family members. Examples of signs include swelling, behavioural or cognitive abnormalities, deformities, and fever.\nAlong with the age and date of diagnosis, this information helps contribute to determining diagnostic latency and delay to diagnosis. The following three options are possible:\nAntenatal: first signs were present before birth.\nAt birth: first signs were present at or shortly after birth (between 0 and 1 month).\nPostnatal: first signs and symptoms were present more than one month after birth."
* diseaseHistory.ageAtFirstClinicalManifestations from RDAgePeriodVS (required)

// Ex.6.4 | Excel row 31 | Date of First Clinical Manifestations
* diseaseHistory.dateOfFirstClinicalManifestations 1..1 date "Date of First Clinical Manifestations" "Calendar date when the patient or clinician first noted clinical symptoms or signs attributable to the disease.\nSymptoms are the subjective qualities that indicate the abnormality or disease. They are perceived by the patient. Examples of symptoms include pain and nausea.\nSigns are objective and can be identified by persons other than the affected indivitual, such as physicians, nurses, and family members. Examples of signs include swelling, behavioural or cognitive abnormalities, deformities, and fever.\nAlong with the age and date of diagnosis, this information helps contribute to determining diagnostic latency and delay to diagnosis."
* diseaseHistory.dateOfFirstClinicalManifestations ^comment = "If the exact date is unknown, the month and year are sufficient."

// Ex.6.5 | Excel row 32 | Heredity (if relevant)
* diseaseHistory.heredity 0..1 CodeableConcept "Heredity (if relevant)" "Whether the disease appears familial, with a pattern of inheritance suspected or confirmed (e.g., autosomal dominant, autosomal recessive, X-linked, mitochondrial, etc). Helps to classify the aetiology of the disease as well as determine the risk to relatives and the need for reproductive counselling."
* diseaseHistory.heredity from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.6.6 | Excel row 33 | Clinical Manifestations
* diseaseHistory.clinicalManifestations 1..1 CodeableConcept "Clinical Manifestations" "Phenotypic descriptions and presentations associated with the rare disease diagnosis that are observed in the patient."
* diseaseHistory.clinicalManifestations ^comment = "The minimum standard is String to describe the clinical presentation via a narrative\nIf SNOMED or HPO are implemented in the Electronic Health Record, it is recommended to additionally code using one of these two terminologies.\nClinical Manifestation provides useful information to help identify or find more easily subgroups of patients within a cohort, to describe patients for whom a diagnosis has not yet been determined, or better define those who present with an atypical clinical presentation"
* diseaseHistory.clinicalManifestations from RDManifestationVS (preferred)

// Ex.6.7 | Excel row 34 | Investigation Results
* diseaseHistory.investigationResults 0..1 Reference(Observation or DiagnosticReport) "Investigation Results" "Relevant diagnostic test results (laboratory, imaging, pathology) that support the diagnosis or are required to monitor disease status (include date and units)."

// Ex.6.8 | Excel row 35 | Disabilities
* diseaseHistory.disabilities 0..1 CodeableConcept "Disabilities" "Description of the functional impairments attributable to the rare disease (mobility, cognitive, sensory, activities of daily living, etc.) with the severity / disability score if assessed"
* diseaseHistory.disabilities ^comment = "If the ICF does not comply, or if needing to describe a phenotype, String can also be used."
* diseaseHistory.disabilities from RDDisabilityVS (preferred)

// Ex.7 | Excel row 36 | Antenatal / Perinatal information (if relevant)
* antenatalPerinatalInformation 0..1 Base "Antenatal / Perinatal information (if relevant)" "Antenatal / Perinatal information (if relevant)"

// Ex.7.1 | Excel row 37 | Anomaly detected antenatally
* antenatalPerinatalInformation.anomalyDetectedAntenatally 0..1 CodeableConcept "Anomaly detected antenatally" "Indicate if any structural or functional foetal anomaly was detected during antenatal imaging or screening (amniotic fluid anomaly, umbilical cord anomaly, foetal anomaly, etc.)."
* antenatalPerinatalInformation.anomalyDetectedAntenatally ^comment = "No: no anomalies were detected during antenatal screening.\nSingle: a single abnormality was detected during antenatal screening.\nMultiple: several abnormalities were detected during antenatal screening."
* antenatalPerinatalInformation.anomalyDetectedAntenatally from RDAntenatalAnomalyVS (required)

// Ex.7.2 | Excel row 38 | Medically assisted procreation
* antenatalPerinatalInformation.medicallyAssistedProcreation 0..1 CodeableConcept "Medically assisted procreation" "Was the patient conceived through a medically assisted reproduction programme?"
* antenatalPerinatalInformation.medicallyAssistedProcreation from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.7.3 | Excel row 39 | Gestational age at birth
* antenatalPerinatalInformation.gestationalAgeAtBirth 0..1 Quantity "Gestational age at birth" "Completed weeks + days at time of delivery (e.g., 38+4 weeks)."

// Ex.7.4 | Excel row 40 | Weight at birth
* antenatalPerinatalInformation.weightAtBirth 0..1 Quantity "Weight at birth" "Neonatal weight at birth."

// Ex.7.5 | Excel row 41 | Height at birth
* antenatalPerinatalInformation.heightAtBirth 0..1 Quantity "Height at birth" "Crown-heel length at birth"

// Ex.7.6 | Excel row 42 | Head circumference at birth
* antenatalPerinatalInformation.headCircumferenceAtBirth 0..1 Quantity "Head circumference at birth" "Neonatal occipitofrontal circumference"

// Ex.7.7 | Excel row 43 | Multiple pregnancy
* antenatalPerinatalInformation.multiplePregnancy[x] 0..1 boolean or integer "Multiple birth" "Indicates whether the patient was part of a multiple birth (boolean), or specifies the actual birth order (integer)."
* antenatalPerinatalInformation.multiplePregnancy[x] ^comment = "The integer value represents actual birth order, not the prenatal ordinal designation. Unknown or not asked may be represented using the standard data-absent-reason extension in a FHIR implementation."
* antenatalPerinatalInformation.multiplePregnancy[x] obeys rd-multiple-birth-revised

// Ex.7.8 | Excel row 44 | Foetopathology Examination
* antenatalPerinatalInformation.foetopathologyExamination 0..1 CodeableConcept "Foetopathology Examination" "Indicate whether a foetal pathological examination (post-termination or stillbirth) was performed."
* antenatalPerinatalInformation.foetopathologyExamination from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.8 | Excel row 45 | Family antecedents in relation to the RD
* familyAntecedents 1..1 Base "Family antecedents in relation to the RD" "Family antecedents in relation to the RD"

// Ex.8.1 | Excel row 46 | Affected member (propositus)
* familyAntecedents.affectedMember 1..1 CodeableConcept "Affected member (propositus)" "If the patient is not the first person of his or her family to be identified with this rare disease, has a propositus / index case been identified?"
* familyAntecedents.affectedMember from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.8.2 | Excel row 47 | Relationship with the affected member
* familyAntecedents.relationshipWithTheAffectedMember 1..1 CodeableConcept "Relationship with the affected member" "What is the relation of propositus case to the patient (mother, father, son, etc.)"
* familyAntecedents.relationshipWithTheAffectedMember from http://hl7.org/fhir/ValueSet/relatedperson-relationshiptype (extensible)

// Ex.8.3 | Excel row 48 | Consanguinity
* familyAntecedents.consanguinity 1..1 CodeableConcept "Consanguinity" "The patient is the product of parents who are blood relatives (parentswho share a common ancestor)."
* familyAntecedents.consanguinity from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.8.4 | Excel row 49 | Other relevant familial antecedents (indicator)
* familyAntecedents.otherFamilialAntecedentsIndicator 1..1 CodeableConcept "Other relevant familial antecedents" "Are there any family medical history items relevant to the rare disease (associated diagnoses, similar symptoms in relatives, miscarriages etc.)"
* familyAntecedents.otherFamilialAntecedentsIndicator from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.8.5 | Excel row 50 | Other relevant familial antecedents (coded details)
* familyAntecedents.otherFamilialAntecedentsDetails 0..* CodeableConcept "Other relevant familial antecedents" "Are there any family medical history items relevant to the rare disease (associated diagnoses, similar symptoms in relatives, miscarriages etc.). If so, please list by providing the relevant codes."
* familyAntecedents.otherFamilialAntecedentsDetails ^comment = "ORPHAcodes (if relevant)\nICD-10\nICD-11\nSNOMED CT"
* familyAntecedents.otherFamilialAntecedentsDetails from RDFamilyConditionVS (extensible)

// Ex.9 | Excel row 51 | Vital Status
* vitalStatus 1..1 Base "Vital Status" "Vital Status"

// Ex.9.1 | Excel row 52 | Vital Status
* vitalStatus.vitalStatus 1..1 CodeableConcept "Vital Status" "Define the last known or the current status of the patient."
* vitalStatus.vitalStatus from RDVitalStatusVS (required)

// Ex.9.2 | Excel row 53 | Link to death certificate
* vitalStatus.linkToDeathCertificate 0..1 Reference(DocumentReference) "Link to death certificate" "If patient is deceased, please either link to the death certificate or state the cause of death."

// Ex.9.3 | Excel row 54 | Cause of Death
* vitalStatus.causeOfDeath 0..1 CodeableConcept "Cause of Death" "If patient is deceased, please either link to the death certificate or state the cause of death."
* vitalStatus.causeOfDeath from http://hl7.org/fhir/ValueSet/condition-code (example)

// Ex.10 | Excel row 55 | Treatments
* treatments 0..* Base "Treatments refer to the medications, therapies, and interventions related to the current episode of care for the patient. It is to be updated for each episode / engagement with the centre." "Treatments refer to the medications, therapies, and interventions related to the current episode of care for the patient. It is to be updated for each episode / engagement with the centre."

// Ex.10.1 | Excel row 56 | Medicinal / Treatment Product
* treatments.medicinalTreatmentProduct 1..1 CodeableConcept "Medicinal / Treatment Product" "Product code of pharmacological agents, biologics, advanced therapy medical products, or other medical products used in the patient’s treatment regimen."
* treatments.medicinalTreatmentProduct ^comment = "This recommendation is consistent with those of the EHDS. If a different local / national protocol or standard is employed at your institution, an interoperability mechanism should be in place to align with the recommended standard of this dataset and the EHDS."
* treatments.medicinalTreatmentProduct from RDMedicationVS (required)

// Ex.10.2 | Excel row 57 | Posology
* treatments.posology 1..1 Dosage "Posology" "Dosage instructions (dose, frequency, route, formulation) for each medicinal product."

// Ex.10.3 | Excel row 58 | Interventions (surgical, other - physiotherapy, etc-)
* treatments.interventions 0..1 CodeableConcept "Interventions (surgical, other - physiotherapy, etc-)" "Non-drug treatments and procedures undergone by the patient (surgical operations, device implants, physiotherapy programs)."
* treatments.interventions from RDInterventionVS (preferred)

// Ex.11 | Excel row 59 | Care Pathway
* carePathway 1..1 Base "Care Pathway" "Care Pathway"

// Ex.11.1 | Excel row 60 | Patient referred by
* carePathway.patientReferredBy 0..1 Identifier "Patient referred by" "The clinician or healthcare professional that referred the patient to the current (rare disease) centre (e.g., GP, another specialist physician), ideally coded via the healthcare professional’s professional identifier."

// Ex.11.2 | Excel row 61 | Date of referral
* carePathway.dateOfReferral 0..1 date "Date of referral" "Date when referral was received by the treating (RD) centre. This information helps to assess wait times and access metrics."

// Ex.11.3 | Excel row 62 | Date of inclusion in the RD centre
* carePathway.dateOfInclusionInTheRDCentre 0..1 date "Date of inclusion in the RD centre" "Date when the patient was first formally registered or included in the rare disease centre’s cohort/system. This data element refers to the patient’s first inclusion and is only to be completed once and does not require updating.\nThis information helps to assess wait times and access metrics."

// Ex.11.4 | Excel row 63 | Names of treating physicians
* carePathway.namesOfTreatingPhysicians 1..1 Reference(Practitioner) "Names of treating physicians" "Clinicians primarily responsible for the patient’s care (treating physician(s))."
* carePathway.namesOfTreatingPhysicians ^comment = "And EHDSHealthProfessional.name"

// Ex.11.5 | Excel row 64 | Rare disease centre
* carePathway.rareDiseaseCentre 1..1 Reference(Organization) "Rare disease centre" "Name of the centre providing specialised rare disease care."

// Ex.11.6 | Excel row 65 | Clinical Service
* carePathway.clinicalService 0..1 CodeableConcept "Clinical Service" "Specific clinical unit / service within the centre responsible for providing care to the patient (e.g., cardiology unit, neuromuscular service etc)."
* carePathway.clinicalService from RDClinicalSpecialtyVS (preferred)

// Ex.11.7 | Excel row 66 | Is the RD Centre part of an ERN
* carePathway.rdCentrePartOfErn 0..1 CodeableConcept "Is the RD Centre part of an ERN" "Data element acting as a flag to indicate whether the treating centre is formally affiliated with a European Reference Network (ERN)."
* carePathway.rdCentrePartOfErn from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.11.8 | Excel row 67 | ERN Name
* carePathway.ernName 0..1 string "ERN Name" "If answering ‘Yes’ to the question above, please provide the name of the ERN that the centre belongs to (e.g., ERN-ITHACA)."

// Ex.11.9 | Excel row 68 | Patient uploaded to ERN Registry
* carePathway.patientUploadedToErnRegistry 0..1 CodeableConcept "Patient uploaded to ERN Registry" "Whether the patient’s de-identified data has been uploaded/shared with an ERN registry"
* carePathway.patientUploadedToErnRegistry from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.12 | Excel row 69 | Care Activities
* careActivities 0..* Base "Care Activities refer to the activities related to the current episode of care for the patient. It is to be completed for each episode / engagement with the centre." "Care Activities refer to the activities related to the current episode of care for the patient. It is to be completed for each episode / engagement with the centre."

// Ex.12.1 | Excel row 70 | Context of the RD Care
* careActivities.contextOfRdCare 0..1 CodeableConcept "Context of the RD Care" "The setting in which the care took place. Options include:\nInpatient admission: patient admission to the centre for a period greater than one day.\nOutpatient visit: scheduled visit made by the patient to a health service for diagnosis, treatment and / or follow-up of their illness. This does not involve a formal admission.\nMultidisciplinary consultation: a multidisciplinary consultation is a process during which the patient is seen or discussed by several healthcare professionals from different disciplines to better coordinate clinical care.\nMDT: multidisciplinary team meetings (MDTs) bring together healthcare professionals from different disciplines whose skills and knowledge are relevant to the patient’s condition and are essential for making decisions in line with scientific best practice and evidence. During MDTs, patient cases are discussed collectively. Decisions that are taken are recorded and are subsequently explained to the patient.\nCPMS: Clinical Patient Management System (CPMS) is a virtual platform that brings together rare disease experts from one or several European Reference Networks to provide diagnostic and/or therapeutic advice on a clinical case.\nDay admission: multidisciplinary medical care concentrated over a less than 24-hour period, not requiring full hospitalisation but also unable to be carried out on an outpatient basis.\nExpert advice on medical record: a medical professional seeks the opinion of one or more healthcare professionals based on their training or specialised expertise. The patient is typically not present. This includes opinions given by electronic correspondence or telephone.\nConsultation in another ward: a healthcare professional gives an opinion on the case of a patient they consult outside their own department.\nTeleconsultation: the purpose of teleconsultation is to enable a medical professional to consult with a patient remotely. Another healthcare professional may be present with the patient and, if necessary, assist the primary medical professional during the teleconsultation.\nOther context: the healthcare activity performed does not fall within any of the contexts mentioned above."
* careActivities.contextOfRdCare from RDCareContextVS (required)

// Ex.12.2 | Excel row 71 | Date of performed RD Care
* careActivities.dateOfPerformedRdCare 1..1 date "Date of performed RD Care" "Date when a specific care activity for the rare disease was performed (consultation, procedure, etc.)"

// Ex.12.3 | Excel row 72 | Objectives of the RD Care
* careActivities.objectivesOfRdCare 0..1 CodeableConcept "Objectives of the RD Care" "Clinical goals for the care episode (diagnostic workup, disease management, rehabilitation, follow-up)."
* careActivities.objectivesOfRdCare ^comment = "If SNOMED CT not available, consider the following alternatives as choices:\nDiagnosis: Determining the nature of a disease or distinguishing between one disease and other alternatives. An assessment may be made through a physical examination, laboratory tests or other investigation techniques.\nDisease Management: Definition of strategies to be adopted for the care of the patient (preventive or therapeutic programme).\nFollow-up: The activity is part of a scheduled review of the patient.\nGenetic counselling: Advising families of the risks of birth defects, so that they can make an informed decision about a current or future pregnancy.\nPrenatal diagnosis: Determining the nature of a pathological condition or disease in an embryo, post-implantation foetus, or pregnant woman.\nPre-implantation diagnosis: determining the nature of a pathological condition or disease in an egg, zygote or blastocyst before implantation. A cytogenetic analysis can detect the presence or absence of a genetic disease.\nEmergency care: first aid or other immediate intervention provided in the event of an accident or health condition that requires urgent attention before any definitive medical and surgical care can be administered.\nMedical procedure: therapeutic procedures, surgical procedures, prescriptions, etc.\nResearch protocol: activity as part of a research protocol carried out outside the usual framework of patient care (cohort, clinical trial, etc.).\nTherapeutic education: teaching or training patients about their own health needs.\nOther: The objective of care does not fall within any of the contexts mentioned above."
* careActivities.objectivesOfRdCare from RDCareObjectiveVS (preferred)

// Ex.12.4 | Excel row 73 | Occupation of the healthcare professional
* careActivities.occupationOfTheHealthcareProfessional 0..1 CodeableConcept "Occupation of the healthcare professional" "Role or profession of the person delivering care."
* careActivities.occupationOfTheHealthcareProfessional ^comment = "If SNOMED CT not available, consider the following alternatives as choices:\nSocial worker: the social worker helps patients and their families with the formalities involved in obtaining benefits and assistance: administrative, social, financial etc.\nDietitian: a dietary specialist who provides nutritional advice and educates patients with metabolic and / or eating difficulties.\nOccupational therapist: occupational therapists assess the patient’s lifestyle and optimise their environment to help reduce disability and assure safe activities of daily living.\nPhysiotherapist: Physiotherapists perform massage and physical therapy with the aim of maintaining, rehabilitating or preventing the deterioration of a patient’s functional abilities.\nPsychologist: Psychological professional who supports the mental health of patients through the different stages of their illness.\nPsychomotor therapist: these therapists help patients suffering from psychomotor disorders by optimising their psychomotor functions: attention difficulties, problems with spatial awareness, etc.\nGenetic counsellor: In conjunction with the geneticist and other physicians treating the patient, genetic counsellors explain the potential risks of passing the disease on to family members and assist in family planning.\nNurse: the nurse provides care designed to maintain or restore the health of a sick person by regularly monitoring the health of patients during their hospitalisation and often during discharge process.\nSpeech therapist: the speech therapist prevents, assesses and treats voice and articulation disorders, communication disorders, speech disorders, oropharyngeal swallowing disorders, as well as other disorders associated with understanding and expressing language.\nSpecialist teacher: the specialised teacher prepares and leads training courses for young people with disabilities (hearing, visual, etc.), ensuring their educational progress.\nPhysician: holder of a licence to practise medicine\nOther paramedical: other paramedical profession not mentioned above."
* careActivities.occupationOfTheHealthcareProfessional from RDOccupationVS (preferred)

// Ex.12.5 | Excel row 74 | Identity of provider
* careActivities.identityOfProvider 0..1 Identifier "Identity of provider" "Identifier for the individual provider who delivered or was responsible for the care."

// Ex.12.6 | Excel row 75 | RD Centre
* careActivities.rdCentre 0..1 Reference(Organization) "RD Centre" "Rare Disease Centre providing the diagnostic and care services – used to link each care activity to the organisational entity."

// Ex.13 | Excel row 76 | Research
* research 1..1 Base "Research" "Research"

// Ex.13.1 | Excel row 77 | Patient Involved in research protocol
* research.patientInvolvedInResearchProtocol 0..1 CodeableConcept "Patient Involved in research protocol" "Whether the patient is enrolled in any active research protocol or clinical trial."
* research.patientInvolvedInResearchProtocol from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.13.2 | Excel row 78 | Agreement to be contacted for protocol
* research.agreementToBeContactedForProtocol 1..1 CodeableConcept "Agreement to be contacted for protocol" "Patient’s consent / agreement to be contacted in the future for clinical research opportunities related to their rare disease"
* research.agreementToBeContactedForProtocol from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.13.3 | Excel row 79 | Patient having previously given a biosample for research
* research.previousBiosampleForResearch 0..1 CodeableConcept "Patient having previously given a biosample for research" "Whether the patient has previously donated biosamples (blood, tissue, DNA, etc.) for research purposes. Allows to develop a biobanking history and determine sample availability for the patient."
* research.previousBiosampleForResearch from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.13.4 | Excel row 80 | Patient having previously given a biosample for molecular diagnosis
* research.previousBiosampleForMolecularDiagnosis 0..1 CodeableConcept "Patient having previously given a biosample for molecular diagnosis" "Whether the patient provided biological material specifically for diagnostic molecular testing. Facilitates access to prior diagnostic testing and sources for variant data."
* research.previousBiosampleForMolecularDiagnosis from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)

// Ex.14 | Excel row 81 | Useful Information
* usefulInformation 0..1 Base "Useful Information" "Useful Information"

// Ex.14.1 | Excel row 82 | Disease information and guidelines
* usefulInformation.diseaseInformationAndGuidelines 0..1 uri "Disease information and guidelines" "Links or references to disease-specific information resources, clinical practice guidelines, or care pathways relevant to the patient’s condition. Provides treating team with decision support and references to best practice care protocols."

// Ex.14.2 | Excel row 83 | Main alert messages
* usefulInformation.mainAlertMessages 0..1 Reference(Flag) "Main alert messages" "Critical clinical alerts concerning the patient that require attention (e.g., allergies, implantable devices, high-risk conditions, medication contraindications).\nHelps to highlight patient safety and alert the treating team at the point of care."

// Ex.14.3 | Excel row 84 | Advanced directives
* usefulInformation.advancedDirectives 0..1 Reference(Consent) "Advanced directives" "Documented patient wishes regarding future healthcare decisions and end-of-life care preferences (Do not resuscitate orders, etc.). Informs treating team of patient’s advanced and legal directives."

// Ex.15 | Excel row 85 | b) Foetal Data Elements
* foetalDataElements 0..1 Base "b) Foetal Data Elements" "b) Foetal Data Elements"

* foetalDataElements.mother 1..1 Base "Mother of the foetus" "Mother of the foetus."
// Ex.15.1 | Excel row 86 | Mother’s Patronymic Name
* foetalDataElements.mother.birthSurname 1..1 string "Mother’s Patronymic Name" "Mother’s legal surname at birth, as listed on her birth certificate."
* foetalDataElements.mother.birthSurname ^comment = "Applicable when Foetus = Yes.\n"

// Ex.15.2 | Excel row 87 | Mother’s Common Surname
* foetalDataElements.mother.currentSurname 0..1 string "Mother’s Common Surname" "Current family name / surname of Mother if different from Patronymic Name. To be used for patient contact and correspondence."
* foetalDataElements.mother.currentSurname ^comment = "Applicable when Foetus = Yes.\n"

// Ex.15.3 | Excel row 88 | Mother’s First Name
* foetalDataElements.mother.givenName 0..1 string "Mother’s First Name" "The mother’s given name as listed on their birth certificate or legal identification"
* foetalDataElements.mother.givenName ^comment = "Applicable when Foetus = Yes.\n"

// Ex.15.4 | Excel row 89 | Mother’s ID Number
* foetalDataElements.mother.identifier 1..* Identifier "Mother’s ID Number" "A unique patient identifier (alphanumerical) used to unambiguously identify the mother within the local health system, ideally in the form of a National Patient Identifier. Facilitates identifying the mother’s dossier if necessary, as well as to link the foetal dossier."
* foetalDataElements.mother.identifier ^comment = "Applicable when Foetus = Yes.\n"

// Ex.15.10 | Excel row 95 | Country of Residence
* foetalDataElements.mother.countryOfResidence 1..1 CodeableConcept "Country of Residence" "Country in which the mother resides\nBeyond correspondence, this information is useful for studies pertaining to disease prevalence and access to care (distances between residence and care activities)."
* foetalDataElements.mother.countryOfResidence ^comment = "Applicable when Foetus = Yes.\n"
* foetalDataElements.mother.countryOfResidence from http://hl7.org/fhir/ValueSet/country (required)

// Ex.15.11 | Excel row 96 | City of Residence
* foetalDataElements.mother.cityOfResidence 1..1 string "City of Residence" "City in which the mother resides.\nBeyond correspondence, this information is useful for studies pertaining to disease prevalence and access to care (distances between residence and care activities)."
* foetalDataElements.mother.cityOfResidence ^comment = "Applicable when Foetus = Yes.\n"

* foetalDataElements.mother.identifier.system 1..1
* foetalDataElements.mother.identifier.value 1..1

* foetalDataElements.pregnancy 1..1 Base "Pregnancy associated with the foetus" "Pregnancy associated with the foetus."
// Ex.15.5 | Excel row 90 | Start Date of Pregnancy
* foetalDataElements.pregnancy.startDate 0..1 date "Start Date of Pregnancy" "The start date of pregnancy, or date of conception, in dd/mm/yyyy format.\nIf the start date of pregnancy is not known precisely, you can enter unknown for the day, month, and/or year."
* foetalDataElements.pregnancy.startDate ^comment = "Applicable when Foetus = Yes.\n"

* foetalDataElements.pregnancy.identifier 0..1 Identifier "Pregnancy identifier" "Stable identifier of this pregnancy, if assigned."
* foetalDataElements.pregnancy.identifier.system 1..1
* foetalDataElements.pregnancy.identifier.value 1..1

* foetalDataElements.foetus 1..1 Base "Foetus-specific information" "Foetus-specific information."
// Ex.15.7 | Excel row 92 | Foetal Sex
* foetalDataElements.foetus.sex 1..1 CodeableConcept "Foetal Sex" "Sex of the foetus\nMale indicates that the foetus is of the male sex\nFemale indicates that the foetus is of the female sex\nIndeterminate indicates that the sex of the foetus is unknown"
* foetalDataElements.foetus.sex ^comment = "Applicable when Foetus = Yes.\n"
* foetalDataElements.foetus.sex from http://hl7.org/fhir/ValueSet/administrative-gender (required)

// Ex.15.8 | Excel row 93 | Foetus First Name
* foetalDataElements.foetus.givenName 0..* string "Foetus First Name" "The foetus’ given name, if decided. May be temporary"
* foetalDataElements.foetus.givenName ^comment = "Applicable when Foetus = Yes.\n"


// Ex.15.6 | Excel row 91 | Multiple Pregnancy; replaces the separate ordinalNumber
* foetalDataElements.foetus.multiplePregnancy[x] 1..1 boolean or integer "Multiple pregnancy" "Indicates whether the foetus is part of a multiple pregnancy (boolean), or specifies the assigned ordinal number of the foetus within the pregnancy (integer)."
* foetalDataElements.foetus.multiplePregnancy[x] ^comment = "Complete a separate dataset for each affected foetus. The integer is a positive prenatal ordinal designation, not necessarily actual birth order and not a substitute for the stable subject identifier. Unknown or not asked may be represented using the standard data-absent-reason extension in a FHIR implementation."
* foetalDataElements.foetus.multiplePregnancy[x] obeys rd-multiple-pregnancy-revised

* obeys rd-foetal-branch-revised and rd-family-details-revised and rd-ern-name-revised and rd-confirmation-method-revised and rd-born-branch-revised and rd-foetal-id-distinct-revised and rd-genetic-content-revised

Invariant: rd-foetal-branch-revised
Description: "Foetal information replaces personal information when foetal status is Yes."
Severity: #error
Expression: "patientIdentification.foetalStatus.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'Y').exists() implies (foetalDataElements.exists() and personalInformation.empty() and demographicInformation.empty())"

Invariant: rd-family-details-revised
Description: "Family history details are required when the indicator is Yes."
Severity: #error
Expression: "familyAntecedents.otherFamilialAntecedentsIndicator.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'Y').exists() implies familyAntecedents.otherFamilialAntecedentsDetails.exists()"

Invariant: rd-ern-name-revised
Description: "ERN name is required when the centre belongs to an ERN."
Severity: #error
Expression: "carePathway.rdCentrePartOfErn.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'Y').exists() implies carePathway.ernName.exists()"

Invariant: rd-confirmation-method-revised
Description: "A confirmation method is recorded only for confirmed diagnoses."
Severity: #error
Expression: "rdDiagnosis.all(methodForDiagnosisConfirmation.exists() implies diagnosisAssertionStatus.coding.where(system = 'http://terminology.hl7.org/CodeSystem/condition-ver-status' and code = 'confirmed').exists())"


Invariant: rd-born-branch-revised
Description: "A known born patient has personal and demographic data and no foetal branch."
Severity: #error
Expression: "patientIdentification.foetalStatus.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'N').exists() implies (personalInformation.exists() and demographicInformation.exists() and foetalDataElements.empty())"

Invariant: rd-foetal-id-distinct-revised
Description: "The subject identifier must not be identical to an identifier of the mother."
Severity: #error
Expression: "patientIdentification.identifier.select(system.length().toString() & ':' & system & value).intersect(foetalDataElements.mother.identifier.select(system.length().toString() & ':' & system & value)).empty()"

Invariant: rd-genetic-content-revised
Description: "Genetic information contains at least one gene finding or chromosomal anomaly."
Severity: #error
Expression: "rdDiagnosis.geneticInformation.all(geneFinding.exists() or chromosomalAnomaly.exists())"


Invariant: rd-multiple-pregnancy-revised
Description: "The assigned ordinal number of the foetus shall be greater than zero."
Severity: #error
Expression: "ofType(integer).all($this > 0)"

Invariant: rd-multiple-birth-revised
Description: "The birth order shall be greater than zero."
Severity: #error
Expression: "ofType(integer).all($this > 0)"
