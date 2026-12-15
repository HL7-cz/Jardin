// Alternative composition of the original Extended DataSet using EHDS logical models.
// Source baseline: ExtendedRareDiseaseDataset.fsh, Ex.0-Ex.15.11 (Excel rows 2-96).
// Every source element is mapped below and in mappings/ExtendedDataDiseaseDataset-EHDS.csv.
Logical: JardinExtendedDataDiseaseDatasetEHDS
Parent: EHDSDataSet
Id: ExtendedDataDiseaseDatasetEHDS
Title: "Extended rare disease dataset based on EHDS model"
Description: "EHDS-based alternative of the complete Extended DataSet for rare disease registration, including the foetal branch. Reuses EHDS logical models and retains source-specific data without conflating distinct clinical meanings."
* ^status = #draft
* ^experimental = false
* ^mapping[0].identity = "extended-dataset"
* ^mapping[0].uri = "http://jardin.eu/fhir/models/StructureDefinition/ExtendedRareDiseaseDataset"
* ^mapping[0].name = "Original Extended DataSet"
* ^mapping[0].comment = "Mappings identify the source element represented by each target. Source Dosage and FHIR references have explicit preservation paths. This model inherits EHDS metadata requirements, including header.status, subject name and administrative gender; these are not inferred from source flags or sex at birth."
* header.subject only JardinSubjectEHDS
* header.subject ^comment = "Always the registered subject, including a foetus. Nested EHDS clinical records refer to this same subject, except pregnancy history, whose subject is the mother. EHDS mandatory name and administrativeGender remain inherited; missing information must be handled explicitly by the eventual implementation without inventing a birth surname or treating sex at birth as administrative gender."

// Ex.0 | Excel row 2 | Consent
* consent 1..1 Base "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care." "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care."

// Ex.0.1. | Excel row 3 | Data Reuse
* consent.dataReuse 1..1 CodeableConcept "Patient's objection for data reuse" "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care."
* consent.dataReuse ^comment = "As per the implementation guidelines of the upcoming European Health Data Space (EHDS) – a Europe wide regulation that will enter into force in all European Member Space – consent will follow an opt-out model. If this is not the model currently employed in your health service or national policy, adhering to your local protocols is acceptable until the adoption of the EHDS. Obtaining informed consent, whether it be opt-in or opt-out, remains, however, a mandatory component of this dataset."
* consent.dataReuse from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)


// Ex.5 | EHDSCondition with rare disease-specific confirmation and genetic findings.
* rdDiagnosis 0..* JardinRareDiseaseConditionEHDS "Rare disease diagnosis" "Rare disease diagnosis, including its code and name, assertion status, confirmation methods and genetic findings."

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
* diseaseHistory.clinicalManifestations 1..1 JardinClinicalManifestationEHDS "Clinical Manifestations" "Phenotypic descriptions and presentations associated with the rare disease diagnosis that are observed in the patient."
* diseaseHistory.clinicalManifestations ^comment = "The minimum standard is String to describe the clinical presentation via a narrative\nIf SNOMED or HPO are implemented in the Electronic Health Record, it is recommended to additionally code using one of these two terminologies.\nClinical Manifestation provides useful information to help identify or find more easily subgroups of patients within a cohort, to describe patients for whom a diagnosis has not yet been determined, or better define those who present with an atypical clinical presentation"

// Ex.6.7 | Excel row 34 | Investigation Results
* diseaseHistory.investigationResults[x] 0..1 EHDSObservation or EHDSMedicalTestReport or EHDSImagingReport or Reference(Observation or DiagnosticReport) "Investigation Results" "Relevant diagnostic test results (laboratory, imaging, pathology) that support the diagnosis or are required to monitor disease status (include date and units)."

// Ex.6.8 | Excel row 35 | Disabilities
* diseaseHistory.disabilities 0..1 JardinDisabilityEHDS "Disabilities" "Description of the functional impairments attributable to the rare disease (mobility, cognitive, sensory, activities of daily living, etc.) with the severity / disability score if assessed"
* diseaseHistory.disabilities ^comment = "If the ICF does not comply, or if needing to describe a phenotype, String can also be used."


// Ex.7 | Excel row 36 | Antenatal / Perinatal information (if relevant)
* antenatalPerinatalInformation 0..1 Base "Antenatal / Perinatal information (if relevant)" "Antenatal / Perinatal information (if relevant)"

// Ex.7.1 | Excel row 37 | Anomaly detected antenatally
* antenatalPerinatalInformation.anomalyDetectedAntenatally 0..1 JardinAntenatalAnomalyEHDS "Anomaly detected antenatally" "Indicate if any structural or functional foetal anomaly was detected during antenatal imaging or screening (amniotic fluid anomaly, umbilical cord anomaly, foetal anomaly, etc.)."
* antenatalPerinatalInformation.anomalyDetectedAntenatally ^comment = "No: no anomalies were detected during antenatal screening.\nSingle: a single abnormality was detected during antenatal screening.\nMultiple: several abnormalities were detected during antenatal screening."

// Ex.7.2 | Excel row 38 | Medically assisted procreation
* antenatalPerinatalInformation.medicallyAssistedProcreation 0..1 JardinAssistedProcreationEHDS "Medically assisted procreation" "Was the patient conceived through a medically assisted reproduction programme?"

// Ex.7.3 | Excel row 39 | Gestational age at birth
* antenatalPerinatalInformation.gestationalAgeAtBirth 0..1 JardinGestationalAgeAtBirthEHDS "Gestational age at birth" "Completed weeks + days at time of delivery (e.g., 38+4 weeks)."

// Ex.7.4 | Excel row 40 | Weight at birth
* antenatalPerinatalInformation.weightAtBirth 0..1 JardinBirthWeightEHDS "Weight at birth" "Neonatal weight at birth."

// Ex.7.5 | Excel row 41 | Height at birth
* antenatalPerinatalInformation.heightAtBirth 0..1 JardinBirthHeightEHDS "Height at birth" "Crown-heel length at birth"

// Ex.7.6 | Excel row 42 | Head circumference at birth
* antenatalPerinatalInformation.headCircumferenceAtBirth 0..1 JardinBirthHeadCircumferenceEHDS "Head circumference at birth" "Neonatal occipitofrontal circumference"

// Ex.7.7 | Excel row 43 | Multiple pregnancy
* antenatalPerinatalInformation.multiplePregnancy 0..1 JardinMultiplePregnancyEHDS "Multiple pregnancy" "Indicator whether birth was part of a multiple pregnancy (twin, triplet, etc.)"

// Ex.7.8 | Excel row 44 | Foetopathology Examination
* antenatalPerinatalInformation.foetopathologyExamination 0..1 JardinFoetopathologyEHDS "Foetopathology Examination" "Indicate whether a foetal pathological examination (post-termination or stillbirth) was performed."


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
* familyAntecedents.otherFamilialAntecedentsDetails 0..* JardinFamilyHistoryConditionEHDS "Other relevant familial antecedents" "Are there any family medical history items relevant to the rare disease (associated diagnoses, similar symptoms in relatives, miscarriages etc.). If so, please list by providing the relevant codes."
* familyAntecedents.otherFamilialAntecedentsDetails ^comment = "ORPHAcodes (if relevant)\nICD-10\nICD-11\nSNOMED CT"


// Ex.9 | Excel row 51 | Vital Status
* deathInformation 0..1 Base "Death information" "Death certificate and cause of death, where applicable. Vital status is represented by header.subject.deceased[x], with loss to follow-up recorded separately."

// Ex.9.2 | Excel row 53 | Link to death certificate
* deathInformation.linkToDeathCertificate[x] 0..1 EHDSAttachment or Reference(DocumentReference) "Link to death certificate" "If patient is deceased, please either link to the death certificate or state the cause of death."

// Ex.9.3 | Excel row 54 | Cause of Death
* deathInformation.causeOfDeath 0..1 JardinCauseOfDeathEHDS "Cause of Death" "If patient is deceased, please either link to the death certificate or state the cause of death."


// Ex.10 | EHDSMedicationUse, EHDSMedication, EHDSDosage and EHDSProcedure.
* treatments 0..* JardinMedicationTreatmentEHDS "Rare disease treatment" "Medications, dosage instructions and associated interventions for each episode of care."

// Ex.11 | Excel row 59 | Care Pathway
* carePathway 1..1 Base "Care Pathway" "Care Pathway"

// Ex.11.1 | Excel row 60 | Patient referred by
* carePathway.referringProfessional 0..1 JardinHealthProfessionalEHDS "Patient referred by" "The clinician or healthcare professional that referred the patient to the current (rare disease) centre (e.g., GP, another specialist physician), ideally coded via the healthcare professional’s professional identifier."

// Ex.11.2 | Excel row 61 | Date of referral
* carePathway.dateOfReferral 0..1 date "Date of referral" "Date when referral was received by the treating (RD) centre. This information helps to assess wait times and access metrics."

// Ex.11.3 | Excel row 62 | Date of inclusion in the RD centre
* carePathway.dateOfInclusionInTheRDCentre 0..1 date "Date of inclusion in the RD centre" "Date when the patient was first formally registered or included in the rare disease centre’s cohort/system. This data element refers to the patient’s first inclusion and is only to be completed once and does not require updating.\nThis information helps to assess wait times and access metrics."

// Ex.11.4 | Excel row 63 | Names of treating physicians
* carePathway.namesOfTreatingPhysicians 1..1 JardinHealthProfessionalEHDS "Names of treating physicians" "Clinicians primarily responsible for the patient’s care (treating physician(s))."
* carePathway.namesOfTreatingPhysicians ^comment = "And EHDSHealthProfessional.name"

// Ex.11.5 | Excel row 64 | Rare disease centre
* carePathway.rareDiseaseCentre 1..1 JardinOrganisationEHDS "Rare disease centre" "Name of the centre providing specialised rare disease care."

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


// Ex.12 | EHDSEncounter with rare disease-specific goals and context.
* careActivities 0..* JardinCareActivityEHDS "Rare disease care activity" "Encounter recording the care date, responsible provider, centre, objectives and context."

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
* usefulInformation.mainAlertMessages[x] 0..1 EHDSAlert or Reference(Flag) "Main alert messages" "Critical clinical alerts concerning the patient that require attention (e.g., allergies, implantable devices, high-risk conditions, medication contraindications).\nHelps to highlight patient safety and alert the treating team at the point of care."

// Ex.14.3 | Excel row 84 | Advanced directives
* usefulInformation.advancedDirectives[x] 0..1 EHDSAdvanceDirective or Reference(Consent) "Advanced directives" "Documented patient wishes regarding future healthcare decisions and end-of-life care preferences (Do not resuscitate orders, etc.). Informs treating team of patient’s advanced and legal directives."


// Ex.15 | Foetal branch; subject identifiers and given names are in header.subject.
* foetalDataElements 0..1 Base "Foetal information" "Information specific to the foetal case, including the mother and the associated pregnancy."
* foetalDataElements.mother 1..1 JardinMotherEHDS "Mother of the foetus" "The mother's name, independent identifiers and residence. The mother is distinct from the registered foetal subject."
* foetalDataElements.pregnancy 1..1 JardinPregnancyEHDS "Associated pregnancy" "Pregnancy start date and multiplicity, recorded as maternal pregnancy history."
* foetalDataElements.sex 1..1 CodeableConcept "Foetal sex" "Sex of the foetus, distinct from sex at birth and administrative gender."
* foetalDataElements.sex from http://hl7.org/fhir/ValueSet/administrative-gender (required)
* foetalDataElements.localIdentifier 0..1 Identifier "Local foetal identifier" "Local identifier of the foetus in the care unit, if applicable. Retained separately from the independently assigned subject identifier."

// Conditional rules use the inherited subject rather than duplicating patient identity.
* obeys jardin-ehds-foetal-branch and jardin-ehds-born-branch and jardin-ehds-family-details and jardin-ehds-ern-name and jardin-ehds-confirmation-method


// Consolidated traceability. One mapping per identity on each container.
// Detailed target paths are documented as data, without redefining inherited child elements.
* consent ^mapping[+].identity = "extended-dataset"
* consent ^mapping[=].map = "Ex.0 | Excel row 2 | consent -> consent"
* consent.dataReuse ^mapping[+].identity = "extended-dataset"
* consent.dataReuse ^mapping[=].map = "Ex.0.1. | Excel row 3 | consent.dataReuse -> consent.dataReuse"
* header.subject ^mapping[+].identity = "extended-dataset"
* header.subject ^mapping[=].map = "Ex.1 | Excel row 4 | patientIdentification -> header.subject\nEx.1.1. | Excel row 5 | patientIdentification.identifier -> header.subject.identifier\nEx.2 | Excel row 6 | administrativeInformation -> header.subject\nEx.2.1 | Excel row 7 | administrativeInformation.foetalStatus -> header.subject.foetalStatus\nEx.3 | Excel row 8 | personalInformation -> header.subject\nEx.3.1 | Excel row 9 | personalInformation.birthSurname -> header.subject.name.birthSurname\nEx.3.2 | Excel row 10 | personalInformation.currentSurname -> header.subject.name.family\nEx.3.3 | Excel row 11 | personalInformation.firstName -> header.subject.name.given\nEx.3.4 | Excel row 12 | personalInformation.dateOfBirth -> header.subject.dateOfBirth\nEx.3.5 | Excel row 13 | personalInformation.sexAtBirth -> header.subject.sexAtBirth\nEx.3.6 | Excel row 14 | personalInformation.countryOfBirth -> header.subject.countryOfBirth\nEx.3.7 | Excel row 15 | personalInformation.cityOfBirth -> header.subject.cityOfBirth\nEx.4 | Excel row 16 | demographicInformation -> header.subject.address\nEx.4.1 | Excel row 17 | demographicInformation.countryOfResidence -> header.subject.address.country\nEx.4.2 | Excel row 18 | demographicInformation.cityOfResidence -> header.subject.address.city\nEx.9.1 | Excel row 52 | vitalStatus.vitalStatus -> header.subject.deceased[x]\nEx.15.8 | Excel row 93 | foetalDataElements.foetusFirstName -> header.subject.name.given"
* rdDiagnosis ^mapping[+].identity = "extended-dataset"
* rdDiagnosis ^mapping[=].map = "Ex.5 | Excel row 19 | rdDiagnosis -> rdDiagnosis\nEx.5.1 | Excel row 20 | rdDiagnosis.diseaseCode -> rdDiagnosis.code\nEx.5.2 | Excel row 21 | rdDiagnosis.diseaseName -> rdDiagnosis.diseaseName\nEx.5.3 | Excel row 22 | rdDiagnosis.diagnosisAssertionStatus -> rdDiagnosis.diagnosisAssertionStatus\nEx.5.4 | Excel row 23 | rdDiagnosis.methodForDiagnosisConfirmation -> rdDiagnosis.methodForDiagnosisConfirmation\nEx.5.5 | Excel row 24 | rdDiagnosis.causativeGene -> rdDiagnosis.geneticInformation.geneFinding.gene\nEx.5.6 | Excel row 25 | rdDiagnosis.geneVariant -> rdDiagnosis.geneticInformation.unassignedVariant.hgvs\nEx.5.7 | Excel row 26 | rdDiagnosis.chromosomalAnomaly -> rdDiagnosis.geneticInformation.chromosomalAnomaly.result.valueCodeableConcept"
* diseaseHistory ^mapping[+].identity = "extended-dataset"
* diseaseHistory ^mapping[=].map = "Ex.6 | Excel row 27 | diseaseHistory -> diseaseHistory"
* diseaseHistory.ageAtDiagnosis ^mapping[+].identity = "extended-dataset"
* diseaseHistory.ageAtDiagnosis ^mapping[=].map = "Ex.6.1 | Excel row 28 | diseaseHistory.ageAtDiagnosis -> diseaseHistory.ageAtDiagnosis"
* diseaseHistory.dateOfDiagnosis ^mapping[+].identity = "extended-dataset"
* diseaseHistory.dateOfDiagnosis ^mapping[=].map = "Ex.6.2 | Excel row 29 | diseaseHistory.dateOfDiagnosis -> diseaseHistory.dateOfDiagnosis"
* diseaseHistory.ageAtFirstClinicalManifestations ^mapping[+].identity = "extended-dataset"
* diseaseHistory.ageAtFirstClinicalManifestations ^mapping[=].map = "Ex.6.3 | Excel row 30 | diseaseHistory.ageAtFirstClinicalManifestations -> diseaseHistory.ageAtFirstClinicalManifestations"
* diseaseHistory.dateOfFirstClinicalManifestations ^mapping[+].identity = "extended-dataset"
* diseaseHistory.dateOfFirstClinicalManifestations ^mapping[=].map = "Ex.6.4 | Excel row 31 | diseaseHistory.dateOfFirstClinicalManifestations -> diseaseHistory.dateOfFirstClinicalManifestations"
* diseaseHistory.heredity ^mapping[+].identity = "extended-dataset"
* diseaseHistory.heredity ^mapping[=].map = "Ex.6.5 | Excel row 32 | diseaseHistory.heredity -> diseaseHistory.heredity"
* diseaseHistory.clinicalManifestations ^mapping[+].identity = "extended-dataset"
* diseaseHistory.clinicalManifestations ^mapping[=].map = "Ex.6.6 | Excel row 33 | diseaseHistory.clinicalManifestations -> diseaseHistory.clinicalManifestations.code"
* diseaseHistory.investigationResults[x] ^mapping[+].identity = "extended-dataset"
* diseaseHistory.investigationResults[x] ^mapping[=].map = "Ex.6.7 | Excel row 34 | diseaseHistory.investigationResults -> diseaseHistory.investigationResults[x]"
* diseaseHistory.disabilities ^mapping[+].identity = "extended-dataset"
* diseaseHistory.disabilities ^mapping[=].map = "Ex.6.8 | Excel row 35 | diseaseHistory.disabilities -> diseaseHistory.disabilities.result.valueCodeableConcept"
* antenatalPerinatalInformation ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation ^mapping[=].map = "Ex.7 | Excel row 36 | antenatalPerinatalInformation -> antenatalPerinatalInformation"
* antenatalPerinatalInformation.anomalyDetectedAntenatally ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.anomalyDetectedAntenatally ^mapping[=].map = "Ex.7.1 | Excel row 37 | antenatalPerinatalInformation.anomalyDetectedAntenatally -> antenatalPerinatalInformation.anomalyDetectedAntenatally.result.valueCodeableConcept"
* antenatalPerinatalInformation.medicallyAssistedProcreation ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.medicallyAssistedProcreation ^mapping[=].map = "Ex.7.2 | Excel row 38 | antenatalPerinatalInformation.medicallyAssistedProcreation -> antenatalPerinatalInformation.medicallyAssistedProcreation.result.valueCodeableConcept"
* antenatalPerinatalInformation.gestationalAgeAtBirth ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.gestationalAgeAtBirth ^mapping[=].map = "Ex.7.3 | Excel row 39 | antenatalPerinatalInformation.gestationalAgeAtBirth -> antenatalPerinatalInformation.gestationalAgeAtBirth.result.valueQuantity"
* antenatalPerinatalInformation.weightAtBirth ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.weightAtBirth ^mapping[=].map = "Ex.7.4 | Excel row 40 | antenatalPerinatalInformation.weightAtBirth -> antenatalPerinatalInformation.weightAtBirth.result.valueQuantity"
* antenatalPerinatalInformation.heightAtBirth ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.heightAtBirth ^mapping[=].map = "Ex.7.5 | Excel row 41 | antenatalPerinatalInformation.heightAtBirth -> antenatalPerinatalInformation.heightAtBirth.result.valueQuantity"
* antenatalPerinatalInformation.headCircumferenceAtBirth ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.headCircumferenceAtBirth ^mapping[=].map = "Ex.7.6 | Excel row 42 | antenatalPerinatalInformation.headCircumferenceAtBirth -> antenatalPerinatalInformation.headCircumferenceAtBirth.result.valueQuantity"
* antenatalPerinatalInformation.multiplePregnancy ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.multiplePregnancy ^mapping[=].map = "Ex.7.7 | Excel row 43 | antenatalPerinatalInformation.multiplePregnancy -> antenatalPerinatalInformation.multiplePregnancy.result.valueCodeableConcept"
* antenatalPerinatalInformation.foetopathologyExamination ^mapping[+].identity = "extended-dataset"
* antenatalPerinatalInformation.foetopathologyExamination ^mapping[=].map = "Ex.7.8 | Excel row 44 | antenatalPerinatalInformation.foetopathologyExamination -> antenatalPerinatalInformation.foetopathologyExamination.result.valueCodeableConcept"
* familyAntecedents ^mapping[+].identity = "extended-dataset"
* familyAntecedents ^mapping[=].map = "Ex.8 | Excel row 45 | familyAntecedents -> familyAntecedents"
* familyAntecedents.affectedMember ^mapping[+].identity = "extended-dataset"
* familyAntecedents.affectedMember ^mapping[=].map = "Ex.8.1 | Excel row 46 | familyAntecedents.affectedMember -> familyAntecedents.affectedMember"
* familyAntecedents.relationshipWithTheAffectedMember ^mapping[+].identity = "extended-dataset"
* familyAntecedents.relationshipWithTheAffectedMember ^mapping[=].map = "Ex.8.2 | Excel row 47 | familyAntecedents.relationshipWithTheAffectedMember -> familyAntecedents.relationshipWithTheAffectedMember"
* familyAntecedents.consanguinity ^mapping[+].identity = "extended-dataset"
* familyAntecedents.consanguinity ^mapping[=].map = "Ex.8.3 | Excel row 48 | familyAntecedents.consanguinity -> familyAntecedents.consanguinity"
* familyAntecedents.otherFamilialAntecedentsIndicator ^mapping[+].identity = "extended-dataset"
* familyAntecedents.otherFamilialAntecedentsIndicator ^mapping[=].map = "Ex.8.4 | Excel row 49 | familyAntecedents.otherFamilialAntecedentsIndicator -> familyAntecedents.otherFamilialAntecedentsIndicator"
* familyAntecedents.otherFamilialAntecedentsDetails ^mapping[+].identity = "extended-dataset"
* familyAntecedents.otherFamilialAntecedentsDetails ^mapping[=].map = "Ex.8.5 | Excel row 50 | familyAntecedents.otherFamilialAntecedentsDetails -> familyAntecedents.otherFamilialAntecedentsDetails.code"
* deathInformation ^mapping[+].identity = "extended-dataset"
* deathInformation ^mapping[=].map = "Ex.9 | Excel row 51 | vitalStatus -> deathInformation"
* deathInformation.linkToDeathCertificate[x] ^mapping[+].identity = "extended-dataset"
* deathInformation.linkToDeathCertificate[x] ^mapping[=].map = "Ex.9.2 | Excel row 53 | vitalStatus.linkToDeathCertificate -> deathInformation.linkToDeathCertificate[x]"
* deathInformation.causeOfDeath ^mapping[+].identity = "extended-dataset"
* deathInformation.causeOfDeath ^mapping[=].map = "Ex.9.3 | Excel row 54 | vitalStatus.causeOfDeath -> deathInformation.causeOfDeath.code"
* treatments ^mapping[+].identity = "extended-dataset"
* treatments ^mapping[=].map = "Ex.10 | Excel row 55 | treatments -> treatments\nEx.10.1 | Excel row 56 | treatments.medicinalTreatmentProduct -> treatments.medication.classification\nEx.10.2 | Excel row 57 | treatments.posology -> treatments.dosageInstructions.sourceDosage\nEx.10.3 | Excel row 58 | treatments.interventions -> treatments.interventions.code"
* carePathway ^mapping[+].identity = "extended-dataset"
* carePathway ^mapping[=].map = "Ex.11 | Excel row 59 | carePathway -> carePathway"
* carePathway.referringProfessional ^mapping[+].identity = "extended-dataset"
* carePathway.referringProfessional ^mapping[=].map = "Ex.11.1 | Excel row 60 | carePathway.patientReferredBy -> carePathway.referringProfessional.identifier"
* carePathway.dateOfReferral ^mapping[+].identity = "extended-dataset"
* carePathway.dateOfReferral ^mapping[=].map = "Ex.11.2 | Excel row 61 | carePathway.dateOfReferral -> carePathway.dateOfReferral"
* carePathway.dateOfInclusionInTheRDCentre ^mapping[+].identity = "extended-dataset"
* carePathway.dateOfInclusionInTheRDCentre ^mapping[=].map = "Ex.11.3 | Excel row 62 | carePathway.dateOfInclusionInTheRDCentre -> carePathway.dateOfInclusionInTheRDCentre"
* carePathway.namesOfTreatingPhysicians ^mapping[+].identity = "extended-dataset"
* carePathway.namesOfTreatingPhysicians ^mapping[=].map = "Ex.11.4 | Excel row 63 | carePathway.namesOfTreatingPhysicians -> carePathway.namesOfTreatingPhysicians.sourceReference"
* carePathway.rareDiseaseCentre ^mapping[+].identity = "extended-dataset"
* carePathway.rareDiseaseCentre ^mapping[=].map = "Ex.11.5 | Excel row 64 | carePathway.rareDiseaseCentre -> carePathway.rareDiseaseCentre.sourceReference"
* carePathway.clinicalService ^mapping[+].identity = "extended-dataset"
* carePathway.clinicalService ^mapping[=].map = "Ex.11.6 | Excel row 65 | carePathway.clinicalService -> carePathway.clinicalService"
* carePathway.rdCentrePartOfErn ^mapping[+].identity = "extended-dataset"
* carePathway.rdCentrePartOfErn ^mapping[=].map = "Ex.11.7 | Excel row 66 | carePathway.rdCentrePartOfErn -> carePathway.rdCentrePartOfErn"
* carePathway.ernName ^mapping[+].identity = "extended-dataset"
* carePathway.ernName ^mapping[=].map = "Ex.11.8 | Excel row 67 | carePathway.ernName -> carePathway.ernName"
* carePathway.patientUploadedToErnRegistry ^mapping[+].identity = "extended-dataset"
* carePathway.patientUploadedToErnRegistry ^mapping[=].map = "Ex.11.9 | Excel row 68 | carePathway.patientUploadedToErnRegistry -> carePathway.patientUploadedToErnRegistry"
* careActivities ^mapping[+].identity = "extended-dataset"
* careActivities ^mapping[=].map = "Ex.12 | Excel row 69 | careActivities -> careActivities\nEx.12.1 | Excel row 70 | careActivities.contextOfRdCare -> careActivities.contextOfRdCare\nEx.12.2 | Excel row 71 | careActivities.dateOfPerformedRdCare -> careActivities.period.start\nEx.12.3 | Excel row 72 | careActivities.objectivesOfRdCare -> careActivities.objectivesOfRdCare\nEx.12.4 | Excel row 73 | careActivities.occupationOfTheHealthcareProfessional -> careActivities.provider.professionalRole.role\nEx.12.5 | Excel row 74 | careActivities.identityOfProvider -> careActivities.provider.identifier\nEx.12.6 | Excel row 75 | careActivities.rdCentre -> careActivities.serviceProvider.sourceReference"
* research ^mapping[+].identity = "extended-dataset"
* research ^mapping[=].map = "Ex.13 | Excel row 76 | research -> research"
* research.patientInvolvedInResearchProtocol ^mapping[+].identity = "extended-dataset"
* research.patientInvolvedInResearchProtocol ^mapping[=].map = "Ex.13.1 | Excel row 77 | research.patientInvolvedInResearchProtocol -> research.patientInvolvedInResearchProtocol"
* research.agreementToBeContactedForProtocol ^mapping[+].identity = "extended-dataset"
* research.agreementToBeContactedForProtocol ^mapping[=].map = "Ex.13.2 | Excel row 78 | research.agreementToBeContactedForProtocol -> research.agreementToBeContactedForProtocol"
* research.previousBiosampleForResearch ^mapping[+].identity = "extended-dataset"
* research.previousBiosampleForResearch ^mapping[=].map = "Ex.13.3 | Excel row 79 | research.previousBiosampleForResearch -> research.previousBiosampleForResearch"
* research.previousBiosampleForMolecularDiagnosis ^mapping[+].identity = "extended-dataset"
* research.previousBiosampleForMolecularDiagnosis ^mapping[=].map = "Ex.13.4 | Excel row 80 | research.previousBiosampleForMolecularDiagnosis -> research.previousBiosampleForMolecularDiagnosis"
* usefulInformation ^mapping[+].identity = "extended-dataset"
* usefulInformation ^mapping[=].map = "Ex.14 | Excel row 81 | usefulInformation -> usefulInformation"
* usefulInformation.diseaseInformationAndGuidelines ^mapping[+].identity = "extended-dataset"
* usefulInformation.diseaseInformationAndGuidelines ^mapping[=].map = "Ex.14.1 | Excel row 82 | usefulInformation.diseaseInformationAndGuidelines -> usefulInformation.diseaseInformationAndGuidelines"
* usefulInformation.mainAlertMessages[x] ^mapping[+].identity = "extended-dataset"
* usefulInformation.mainAlertMessages[x] ^mapping[=].map = "Ex.14.2 | Excel row 83 | usefulInformation.mainAlertMessages -> usefulInformation.mainAlertMessages[x]"
* usefulInformation.advancedDirectives[x] ^mapping[+].identity = "extended-dataset"
* usefulInformation.advancedDirectives[x] ^mapping[=].map = "Ex.14.3 | Excel row 84 | usefulInformation.advancedDirectives -> usefulInformation.advancedDirectives[x]"
* foetalDataElements ^mapping[+].identity = "extended-dataset"
* foetalDataElements ^mapping[=].map = "Ex.15 | Excel row 85 | foetalDataElements -> foetalDataElements"
* foetalDataElements.mother ^mapping[+].identity = "extended-dataset"
* foetalDataElements.mother ^mapping[=].map = "Ex.15.1 | Excel row 86 | foetalDataElements.motherPatronymicName -> foetalDataElements.mother.name.birthSurname\nEx.15.2 | Excel row 87 | foetalDataElements.motherCommonSurname -> foetalDataElements.mother.name.family\nEx.15.3 | Excel row 88 | foetalDataElements.motherFirstName -> foetalDataElements.mother.name.given\nEx.15.4 | Excel row 89 | foetalDataElements.motherIdNumber -> foetalDataElements.mother.identifier\nEx.15.10 | Excel row 95 | foetalDataElements.countryOfResidence -> foetalDataElements.mother.address.country\nEx.15.11 | Excel row 96 | foetalDataElements.cityOfResidence -> foetalDataElements.mother.address.city"
* foetalDataElements.pregnancy ^mapping[+].identity = "extended-dataset"
* foetalDataElements.pregnancy ^mapping[=].map = "Ex.15.5 | Excel row 90 | foetalDataElements.startDateOfPregnancy -> foetalDataElements.pregnancy.startDate\nEx.15.6 | Excel row 91 | foetalDataElements.multiplePregnancy -> foetalDataElements.pregnancy.multiplePregnancy"
* foetalDataElements.sex ^mapping[+].identity = "extended-dataset"
* foetalDataElements.sex ^mapping[=].map = "Ex.15.7 | Excel row 92 | foetalDataElements.foetalSex -> foetalDataElements.sex"
* foetalDataElements.localIdentifier ^mapping[+].identity = "extended-dataset"
* foetalDataElements.localIdentifier ^mapping[=].map = "Ex.15.9 | Excel row 94 | foetalDataElements.foetalId -> foetalDataElements.localIdentifier"

Invariant: jardin-ehds-foetal-branch
Description: "A foetal case has its foetal branch and no birth-specific subject information."
Severity: #error
Expression: "header.subject.foetalStatus.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'Y').exists() implies (foetalDataElements.exists() and header.subject.dateOfBirth.empty() and header.subject.countryOfBirth.empty() and header.subject.cityOfBirth.empty() and header.subject.sexAtBirth.empty() and header.subject.name.birthSurname.empty())"

Invariant: jardin-ehds-born-branch
Description: "A known born patient has a birth surname, sex at birth and residence, and no foetal branch."
Severity: #error
Expression: "header.subject.foetalStatus.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'N').exists() implies (header.subject.name.birthSurname.exists() and header.subject.sexAtBirth.exists() and header.subject.address.exists() and foetalDataElements.empty())"

Invariant: jardin-ehds-family-details
Description: "Family history details are required when the indicator is Yes."
Severity: #error
Expression: "familyAntecedents.otherFamilialAntecedentsIndicator.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'Y').exists() implies familyAntecedents.otherFamilialAntecedentsDetails.exists()"

Invariant: jardin-ehds-ern-name
Description: "ERN name is required when the centre belongs to an ERN."
Severity: #error
Expression: "carePathway.rdCentrePartOfErn.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0532' and code = 'Y').exists() implies carePathway.ernName.exists()"

Invariant: jardin-ehds-confirmation-method
Description: "A confirmation method is recorded only for confirmed diagnoses."
Severity: #error
Expression: "rdDiagnosis.all(methodForDiagnosisConfirmation.exists() implies diagnosisAssertionStatus.coding.where(system = 'http://terminology.hl7.org/CodeSystem/condition-ver-status' and code = 'confirmed').exists())"
