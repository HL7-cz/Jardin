Logical: JardinAntenatalAnomalyEHDS
Parent: JardinCodedObservationEHDS
Id: JardinAntenatalAnomalyEHDS
Title: "Jardin antenatal anomaly screening result model"
Description: "Antenatal anomaly screening result represented by a specialised EHDS observation. Constraints belong to the inherited observation fields, so consumers can reuse the complete logical type without inline redefinition."
* ^status = #draft
* ^experimental = false
* type = JardinDatasetObservationTypeCS#antenatal-anomalies
* result.valueCodeableConcept from RDAntenatalAnomalyVS (required)
