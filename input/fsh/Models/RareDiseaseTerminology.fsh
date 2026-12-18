// Draft terminology proposals. External system availability and expansions require verification.

CodeSystem: RDAgePeriodCS
Id: RDAgePeriodCS
Title: "Age period (code system)"
Description: "Dataset-specific categories for age period."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #antenatal "Antenatal"
* #at-birth "At birth (0 to 1 month)"
* #postnatal "Postnatal (more than one month)"

ValueSet: RDAgePeriodVS
Id: RDAgePeriodVS
Title: "Age period"
Description: "Age period. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system RDAgePeriodCS

ValueSet: RDAgePeriodSctVS
Id: RDAgePeriodSctVS
Title: "Age period (SNOMED CT)"
Description: "SNOMED CT alternative to RDAgePeriodVS for antenatal, neonatal and postnatal timing. This is not an exact mapping of the dataset age bands: neonatal timing does not express an exact calendar-month boundary, and the period between birth and death includes neonatal life rather than only ages greater than one month."
* ^status = #draft
* ^experimental = false
* ^copyright = "This value set includes content from SNOMED CT, which is copyright of SNOMED International. SNOMED CT licensing conditions apply."
// Verified terminology references:
// https://hl7.org/fhir/6.0.0-ballot5/valueset-prepare-patient-prior-specimen-collection.html
// https://docs.snomed.org/education/snomed-ct-education-editorial-guide/readme/authoring/domain-specific-modeling/clinical-finding-and-disorder/clinical-finding-and-disorder-modeling/specific-clinical-finding-and-disorder-modeling/maternal-fetal-neonatal
* http://snomed.info/sct#263675000 "Antenatal"
* http://snomed.info/sct#255407002 "Neonatal"
// Do not use 263844007 (Maternal postnatal period) for the patient's age period.
* http://snomed.info/sct#767023003 "Period of life beginning after birth and ending before death"

// CodeSystem: RDAntenatalAnomalyCS
// Id: RDAntenatalAnomalyCS
// Title: "Antenatal anomalies"
// Description: "Dataset-specific categories for antenatal anomalies."
// * ^status = #draft
// * ^caseSensitive = true
// * ^content = #complete
// * #no "No"
// * #single "Single"
// * #multiple "Multiple"

// ValueSet: RDAntenatalAnomalyVS
// Id: RDAntenatalAnomalyVS
// Title: "Antenatal anomalies"
// Description: "Antenatal anomalies. Draft binding for the rare disease dataset."
// * ^status = #draft
// * include codes from system RDAntenatalAnomalyCS

ValueSet: RDAntenatalAnomalyVS
Id: RDAntenatalAnomalySctVS
Title: "Antenatal anomalies (SNOMED CT)"
Description: "SNOMED CT alternative to RDAntenatalAnomalyVS for anomalies detected during antenatal screening. No means no anomalies were detected; Singular means one anomaly was detected; Multiple means more than one anomaly was detected. These qualifiers describe the screening result and do not by themselves encode antenatal timing or the type of anomaly."
* ^status = #draft
* ^experimental = false
* ^copyright = "This value set includes content from SNOMED CT, which is copyright of SNOMED International. SNOMED CT licensing conditions apply."
// Same concepts as the ANS antenatal malformation value set:
// https://ansforge.github.io/IG-terminologie-de-sante/ig/main/ValueSet-jdv-malformation-antenatale-cisis.html
* http://snomed.info/sct#373067005 "No"
* http://snomed.info/sct#50607009 "Singular"
* http://snomed.info/sct#255204007 "Multiple"

CodeSystem: RDVitalStatusCS
Id: RDVitalStatusCS
Title: "Vital status (code system)"
Description: "Dataset-specific categories for vital status."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #alive "Alive"
* #deceased "Deceased"
* #lost-to-follow-up "Lost to Follow Up"

ValueSet: RDVitalStatusVS
Id: RDVitalStatusVS
Title: "Vital status"
Description: "Vital status. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system RDVitalStatusCS

CodeSystem: RDCareContextCS
Id: RDCareContextCS
Title: "Context of rare disease care (code system)"
Description: "Dataset-specific categories for context of rare disease care."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #inpatient-admission "Inpatient admission"
* #outpatient-visit "Outpatient visit"
* #multidisciplinary-consultation "Multidisciplinary consultation"
* #mdt "Mdt"
* #cpms "Cpms"
* #day-admission "Day admission"
* #expert-advice-on-medical-record "Expert advice on medical record"
* #consultation-in-another-ward "Consultation in another ward"
* #teleconsultation "Teleconsultation"
* #other "Other"

ValueSet: RDCareContextVS
Id: RDCareContextVS
Title: "Context of rare disease care"
Description: "Context of rare disease care. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system RDCareContextCS

CodeSystem: RDDiagnosticMethodCategoryCS
Id: RDDiagnosticMethodCategoryCS
Title: "Diagnostic method categories (code system)"
Description: "Dataset-specific categories for diagnostic method categories."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #clinical "Clinical"
* #genetic-testing "Genetic testing"
* #biochemical "Biochemical"
* #biological "Biological"
* #imaging "Imaging"
* #functional-exploration "Functional exploration"
* #pathological-anatomy "Pathological anatomy"
* #other "Other"

ValueSet: RDDiagnosticMethodCategoryVS
Id: RDDiagnosticMethodCategoryVS
Title: "Diagnostic method categories"
Description: "Diagnostic method categories. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system RDDiagnosticMethodCategoryCS

ValueSet: RDDiagnosticMethodVS
Id: RDDiagnosticMethodVS
Title: "Diagnostic confirmation methods"
Description: "Diagnostic confirmation methods. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from valueset RDDiagnosticMethodCategoryVS
// LOINC subset to be curated; do not include all LOINC observations.

ValueSet: RDVerificationVS
Id: RDVerificationVS
Title: "Diagnosis assertion status"
Description: "Diagnosis assertion status. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* http://terminology.hl7.org/CodeSystem/condition-ver-status#unconfirmed
* http://terminology.hl7.org/CodeSystem/condition-ver-status#provisional
* http://terminology.hl7.org/CodeSystem/condition-ver-status#confirmed
* http://terminology.hl7.org/CodeSystem/condition-ver-status#refuted
* http://terminology.hl7.org/CodeSystem/condition-ver-status#entered-in-error

// ValueSet: RDCountryVS
// Id: RDCountryVS
// Title: "ISO 3166-1 alpha-2 countries"
// Description: "ISO 3166-1 alpha-2 countries. Draft binding for the rare disease dataset."
// * ^status = #draft
// * include codes from system urn:iso:std:iso:3166 where code regex "^[A-Z]{2}$"

ValueSet: RDOrphaVS
Id: RDOrphaVS
Title: "Orphanet rare diseases"
Description: "Orphanet rare diseases. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://www.orpha.net

ValueSet: RDGeneVS
Id: RDGeneVS
Title: "HGNC genes"
Description: "HGNC genes. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://www.genenames.org/geneId

ValueSet: RDVariantVS
Id: RDVariantVS
Title: "HGVS variants"
Description: "HGVS variants. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://varnomen.hgvs.org

ValueSet: RDChromosomeVS
Id: RDChromosomeVS
Title: "Chromosomal anomalies"
Description: "Chromosomal anomalies. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://varnomen.hgvs.org
* include codes from system http://iscn.karger.com

ValueSet: RDManifestationVS
Id: RDManifestationVS
Title: "Clinical manifestations"
Description: "Clinical manifestations. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://snomed.info/sct where concept is-a #404684003
* include codes from system http://human-phenotype-ontology.org

ValueSet: RDDisabilityVS
Id: RDDisabilityVS
Title: "ICF functional status"
Description: "ICF functional status. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://hl7.org/fhir/sid/icf

ValueSet: RDFamilyConditionVS
Id: RDFamilyConditionVS
Title: "Family history conditions"
Description: "Family history conditions. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://www.orpha.net
* include codes from system http://hl7.org/fhir/sid/icd-10
* include codes from system http://id.who.int/icd/release/11/mms
* include codes from system http://snomed.info/sct

ValueSet: RDMedicationVS
Id: RDMedicationVS
Title: "ATC medicinal classification"
Description: "ATC medicinal classification. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://www.whocc.no/atc

ValueSet: RDInterventionVS
Id: RDInterventionVS
Title: "Interventions"
Description: "Interventions. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://snomed.info/sct where concept is-a #71388002

ValueSet: RDClinicalSpecialtyVS
Id: RDClinicalSpecialtyVS
Title: "Clinical specialties"
Description: "Clinical specialties. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://snomed.info/sct where concept is-a #394658006

CodeSystem: RDCareObjectiveCategoryCS
Id: RDCareObjectiveCategoryCS
Title: "Care objective categories (code system)"
Description: "Dataset-specific categories for care objective categories."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #diagnosis "Diagnosis"
* #disease-management "Disease management"
* #follow-up "Follow up"
* #genetic-counselling "Genetic counselling"
* #prenatal-diagnosis "Prenatal diagnosis"
* #pre-implantation-diagnosis "Pre implantation diagnosis"
* #emergency-care "Emergency care"
* #medical-procedure "Medical procedure"
* #research-protocol "Research protocol"
* #therapeutic-education "Therapeutic education"
* #other "Other"

ValueSet: RDCareObjectiveCategoryVS
Id: RDCareObjectiveCategoryVS
Title: "Care objective categories"
Description: "Care objective categories. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system RDCareObjectiveCategoryCS

ValueSet: RDCareObjectiveVS
Id: RDCareObjectiveVS
Title: "Care objectives"
Description: "Care objectives. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from valueset http://hl7.org/fhir/ValueSet/encounter-reason
* include codes from valueset RDCareObjectiveCategoryVS

CodeSystem: RDOccupationCategoryCS
Id: RDOccupationCategoryCS
Title: "Occupation categories (code system)"
Description: "Dataset-specific categories for occupation categories."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #social-worker "Social worker"
* #dietitian "Dietitian"
* #occupational-therapist "Occupational therapist"
* #physiotherapist "Physiotherapist"
* #psychologist "Psychologist"
* #psychomotor-therapist "Psychomotor therapist"
* #genetic-counsellor "Genetic counsellor"
* #nurse "Nurse"
* #speech-therapist "Speech therapist"
* #specialist-teacher "Specialist teacher"
* #physician "Physician"
* #other-paramedical "Other paramedical"

ValueSet: RDOccupationCategoryVS
Id: RDOccupationCategoryVS
Title: "Occupation categories"
Description: "Occupation categories. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system RDOccupationCategoryCS

ValueSet: RDOccupationVS
Id: RDOccupationVS
Title: "Healthcare occupation"
Description: "Healthcare occupation. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://snomed.info/sct where concept is-a #223366009
* include codes from valueset RDOccupationCategoryVS

Alias: $ActReason = http://terminology.hl7.org/CodeSystem/v3-ActReason
ValueSet: RDPurposeOfUseVS
Id: RDPurposeOfUse
Title: "Consent purpose of use"
Description: "Consent purpose of use. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false

* $ActReason#HRESCH //"healthcare research"
* $ActReason#DSRCH // "disease specific healthcare research"
* $ActReason#POARCH //"population origins or ancestry healthcare research"
* $ActReason#POPHLTH // "population health"
* $ActReason#PUBHLTH // "public health"

ValueSet: RDProceduresVS
Id: RDProceduresVS
Title: "Procedures performed on undiagnosed RD patients"
Description: "How the undiagnosed case is defined. Draft binding for the rare disease dataset."
* ^status = #draft
* ^experimental = false
* include codes from system http://snomed.info/sct where concept is-a #363778006 "Phenotype determination (procedure)"
* include codes from system http://snomed.info/sct where concept is-a #363779003 "Genotype determination (procedure)"
