Logical: JardinSubjectEHDS
Parent: EHDSPatient
Id: JardinSubjectEHDS
Title: "Jardin dataset subject model"
Description: "EHDS patient information for the born patient or foetus who is the subject of the Extended DataSet. Birth-specific facts are separate from administrative gender and are optional for a foetus."
* ^status = #draft
* ^experimental = false
* name only JardinSubjectNameEHDS
* identifier ^comment = "Stable identifiers of the subject, including independently assigned identifiers for a foetus. Do not substitute an identifier of the mother. For secondary use, apply the agreed pseudonymisation or anonymisation rules."
* dateOfBirth ^extension[$data-use][0].valueCode = #secondary
* dateOfBirth ^comment = "Not applicable before birth. EHDS dateTime supports a calendar date, including reduced precision."
* deceased[x] ^comment = "Represents the source alive/deceased status: false means alive, true means deceased; an actual death date may be supplied instead. Loss to follow-up does not determine whether the patient is deceased."
* lostToFollowUp 0..1 boolean "Lost to follow-up" "Whether the subject is lost to follow-up. The source lost-to-follow-up status maps to true without inferring any value for deceased[x]."
* address only JardinResidenceAddressEHDS
* address ^comment = "Residence of the subject, not the mother's residence. For a foetus, the mother's residence is recorded on foetalDataElements.mother.address."
* foetalStatus 1..1 CodeableConcept "Foetal status" "Whether the subject is a foetus rather than a born person."
* foetalStatus from http://terminology.hl7.org/ValueSet/yes-no-unknown-not-asked (required)
* sexAtBirth 0..1 CodeableConcept "Sex at birth" "Sex of the patient as designated on their birth certificate. This is distinct from EHDS administrativeGender, genderIdentity and sexForClinicalUse. Not applicable before birth."
* sexAtBirth from http://hl7.org/fhir/ValueSet/administrative-gender (required)
* countryOfBirth 0..1 CodeableConcept "Country of birth" "Country in which the patient was born. This is not a residence address. Not applicable before birth."
* countryOfBirth from http://hl7.org/fhir/ValueSet/country (required)
* cityOfBirth 0..1 string "City of birth" "City in which the patient was born. Not applicable before birth."
// EHDSAddress requires a country, so optional birthplace fields are kept separately:
// this preserves the ability to record a city of birth without a known country.

