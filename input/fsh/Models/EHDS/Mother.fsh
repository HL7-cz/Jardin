Logical: JardinMotherEHDS
Parent: EHDSRelatedPerson
Id: JardinMotherEHDS
Title: "Jardin mother of foetal subject model"
Description: "EHDS related person representing the mother of the foetus who is the dataset subject."
* ^status = #draft
* ^experimental = false
* identifier 1..*
* name only JardinPatientName
* address 1..*
* address only JardinResidenceAddressEHDS
* subject ^comment = "Identifies the same foetus as the dataset header.subject, not the mother."
* relationship ^definition = "The related person is the mother of the foetus who is the dataset subject."

