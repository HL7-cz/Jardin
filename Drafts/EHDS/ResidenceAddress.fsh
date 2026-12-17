Logical: JardinResidenceAddressEHDS
Parent: EHDSAddress
Id: JardinResidenceAddressEHDS
Title: "Jardin residence address model"
Description: "EHDS address with the country and city required by the Extended DataSet residence information."
* ^status = #draft
* ^experimental = false
* city 1..1
* country from http://hl7.org/fhir/ValueSet/country (required)

