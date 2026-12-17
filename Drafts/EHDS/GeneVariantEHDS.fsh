Logical: JardinGeneVariantEHDS
Parent: Base
Id: JardinGeneVariantEHDS
Title: "Jardin gene variant model"
Description: "A distinct genetic variant, with its HGVS representations and allelic state, following ExtendedRareDiseaseDatasetRevised. Multiple HGVS expressions can describe the same variant at different sequence levels."
* ^status = #draft
* ^experimental = false
* hgvs 1..* CodeableConcept "HGVS representation" "HGVS expressions describing this variant. Repeat hgvs for alternative sequence-level representations of the same variant; repeat variant for distinct variants."
* hgvs from RDVariantVS (preferred)
* allelicState 0..1 CodeableConcept "Allelic state" "Observed allelic state of this variant, when known."
* allelicState from http://loinc.org/vs/LL381-5 (extensible)
