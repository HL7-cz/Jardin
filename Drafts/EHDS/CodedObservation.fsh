Logical: JardinCodedObservationEHDS
Parent: EHDSObservation
Id: JardinCodedObservationEHDS
Title: "Jardin coded observation model"
Description: "EHDS observation carrying a coded Extended DataSet result. The enclosing element fixes the observation type and binds its result."
* ^status = #draft
* ^experimental = false
* result.value[x] only CodeableConcept
* result.valueCodeableConcept 1..1

