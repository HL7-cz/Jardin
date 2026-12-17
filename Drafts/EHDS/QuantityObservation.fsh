Logical: JardinQuantityObservationEHDS
Parent: EHDSObservation
Id: JardinQuantityObservationEHDS
Title: "Jardin quantity observation model"
Description: "EHDS observation carrying a quantitative Extended DataSet result with its unit. The enclosing element fixes the observation type."
* ^status = #draft
* ^experimental = false
* result.value[x] only Quantity
* result.valueQuantity 1..1

