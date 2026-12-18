Logical: CommonRareDiseaseDataset
Parent: Base
Id: CommonRareDiseaseDataset
Title: "Common dataset for rare disease registration"
Description: "Logical information model derived from the Common DataSet worksheet."
* ^status = #draft
* ^experimental = false

* consent 1..* Base "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care." "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care."
// Ex.0.1. | Excel row 3 | Data Reuse
  * purpose 1..1 CodeableConcept "Consent for secondary purposes (e.g., research, registries, public health) beyond direct / primary care." "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care."
  * purpose from RDPurposeOfUse (extensible)
  * dataReuse 1..1 CodeableConcept "Patient's objection for data reuse" "A record that the patient (or their legal guardian) has explicitly objected to reuse of their deidentified data for secondary purposes (e.g., research, registries, public health) beyond direct / primary care."
    * ^comment = "As per the implementation guidelines of the upcoming European Health Data Space (EHDS) – a Europe wide regulation that will enter into force in all European Member Space – consent will follow an opt-out model. If this is not the model currently employed in your health service or national policy, adhering to your local protocols is acceptable until the adoption of the EHDS. Obtaining informed consent, whether it be opt-in or opt-out, remains, however, a mandatory component of this dataset."
  * dataReuse from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
* personalInformation 0..1 Base "Personal Information" "Personal Information"
  * identifier 1..* Identifier "Subject identifier" "For secondary data use, the patient will be deidentified via an anonymisation or pseudonymisation process as per national / institutional guidelines."
  * dateOfBirth 0..1 date "Date of birth of the patient" "Calendar date of when the patient was born (DD-MM-YYYY) as registered on their birth certificate. If unknown, you have the possibility to indicate this."
  * sexAtBirth 1..1 CodeableConcept "Sex at birth" "Sex of the patient as designated on their birth certificate.\n•\tMale indicates that the patient is of the male sex\n•\tFemale indicates that the patient is of the female sex\n•\tIndeterminate indicates that the sex of the patient unknown."
  * sexAtBirth from http://hl7.org/fhir/ValueSet/administrative-gender (required)
* rdDiagnosis 0..* Base "Clinical diagnosis of patient" "Clinical diagnosis of patient"
  * diseaseCode 1..1 CodeableConcept "Clinical diagnosis of patient, as per the Orphanet nomenclature of rare diseases." "When the condition is not available in the Orphanet nomenclature, it is recommended to:\n•\tUse broad / group codes and one of the non-confirmed diagnosis assertion statuses (see below)\n•\tFill in the genetic information group if the mutated gene has been identified.\n\nIn the case of a rare disorder for which all reasonable efforts have been done by rare diseases experts to determine a diagnosis as per the state of the art and available diagnostic capabilities, but for which this process did not conclude on a clinically known concept, the ORPHAcode ORPHA:616874 may be considered (Rare disorder without a determined diagnosis after full investigation)."
  * diseaseCode ^comment = "It is recommended that rare diseases are coded at the lowest (most granular) ORPHAcode available, including subtypes of disorders.\nWhen the condition is not available in the Orphanet nomenclature, it is recommended to:\nUse broad / group codes and one of the non-confirmed diagnosis assertion statuses (see below)\nFill in the genetic information group if the mutated gene has been identified.\nIn the case of a rare disorder for which all reasonable efforts have been done by rare diseases experts to determine a diagnosis as per the state of the art and available diagnostic capabilities, but for which this process did not conclude on a clinically known concept, the ORPHAcode ORPHA:616874 may be considered (Rare disorder without a determined diagnosis after full investigation).\nUnder certain conditions, more than one ORPHAcode is allowed. For further information on these specific use-cases, please consult the OD4RD Wiki on Good practice guidelines on Orphanet Nomenclature.\nThis guideline is consistent with that of the EHDS, in that rare diseases should be coded with an ORPHAcode. Depending on the coding mechanism employed by your service, for example delayed transcoding from a generic coding system such as the ICD, this protocol can be maintained as long as the patient is also assigned an ORPHAcode for their rare disease diagnosis."
  * diseaseCode from RDOrphaVS (required)
  * geneticInformation 0..1 Base "Genetic information" "Confirmed genetic findings implicated in this rare disease."
    * geneFinding 0..* Base "Gene finding" "A confirmed implicated gene and its associated variants, when known."
      * gene 1..1 CodeableConcept "Causative gene" "Gene(s) identified as causative or strongly implicated in the patient’s disease. This information is important to understand disease aetiology and potential eligibility for gene-targeted therapies or trials."
      * gene ^comment = "This data elements refers only to confirmed implicated genes (not suspected). More than one gene is allowed to be entered."
      * gene from RDGeneVS (required)
  * diseaseHistory 1..1 Base "DiseaseHistory" "DiseaseHistory"
    * ageAtDiagnosis 1..1 CodeableConcept "Age at Diagnosis" "Time in the patient's life at which the clinical diagnosis of the rare disease was made. The following three options are possible:\nAntenatal: clinical diagnosis was made before birth.\nAt birth: clinical diagnosis was made shortly after birth (between 0 and 1 month of age).\nPostnatal: clinical diagnosis was made more than one month after birth."
    * ageAtDiagnosis from RDAgePeriodVS (required)
    * ageAtOnset 1..1 CodeableConcept "Age at First Clinical Manifestations" "Time in the patient's life at which the patient or clinician first noted clinical symptoms or signs attributable to the disease.\nSymptoms are the subjective qualities that indicate the abnormality or disease. They are perceived by the patient. Examples of symptoms include pain and nausea.\nSigns are objective and can be identified by persons other than the affected individual, such as physicians, nurses, and family members. Examples of signs include swelling, behavioural or cognitive abnormalities, deformities, and fever.\nAlong with the age and date of diagnosis, this information helps contribute to determining diagnostic latency and delay to diagnosis. The following three options are possible:\nAntenatal: first signs were present before birth.\nAt birth: first signs were present at or shortly after birth (between 0 and 1 month).\nPostnatal: first signs and symptoms were present more than one month after birth."
    * ageAtOnset from RDAgePeriodVS (required)

* undiagnosedCase 0..* CodeableConcept "How the undiagnosed case is defined" "!!! only on the common data set, not in extended !!!"
* undiagnosedCase from RDProceduresVS (required)

* vitalStatus 1..1 Base "Vital Status" "Vital Status"
  * vitalStatus 1..1 CodeableConcept "Vital Status" "Define the last known or the current status of the patient."
  * vitalStatus from RDVitalStatusVS (required)
  * dateOfDeath 0..1 date "Patient's date of death" "!!! Not in the extended dataset !!!"

* carePathway 0..1 Base "Care Pathway" "Care Pathway"
  * dateOfInclusionInTheRDCentre 0..1 date "Date of first contact with specialised centre" "Date when the patient was first formally registered or included in the rare disease centre’s cohort/system. This data element refers to the patient’s first inclusion and is only to be completed once and does not require updating.\nThis information helps to assess wait times and access metrics."

* research 1..1 Base "Research" "Research"
  * agreementToBeContactedForProtocol 1..1 CodeableConcept "Agreement to be contacted for protocol" "Patient’s consent / agreement to be contacted in the future for clinical research opportunities related to their rare disease"
  * agreementToBeContactedForProtocol from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
  * previousBiosampleForResearch 0..1 CodeableConcept "Patient having previously given a biosample for research" "Whether the patient has previously donated biosamples (blood, tissue, DNA, etc.) for research purposes. Allows to develop a biobanking history and determine sample availability for the patient."
  * previousBiosampleForResearch from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
  * biobank 0..1 Reference(Organization) "Biobank where biological sample is stored" "!!! Does not exist in the extended data set !!!"




