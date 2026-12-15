CodeSystem: RDDataUseCS
Id: data-use
Title: "Data use categories (code system)"
Description: "Intended purposes of data elements in the rare disease logical models."
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #primary "Primary use" "Use of data for the provision of care to the individual."
* #secondary "Secondary use" "Reuse of data for purposes such as research, registries, epidemiology and public health."

ValueSet: RDDataUseVS
Id: data-use
Title: "Data use categories"
Description: "Permitted intended purposes for a data element."
* ^status = #draft
* ^experimental = false
* include codes from system RDDataUseCS

Extension: RDDataUse
Id: data-use
Title: "Intended data use"
Description: "Identifies an intended use of a data element. Repeat the extension with primary and secondary when both purposes apply. Absence of the extension means the intended use has not been specified. This annotation does not define implementation obligations, change cardinality, or authorize access to patient data."
Context: ElementDefinition
* ^status = #draft
* ^experimental = false
* . 0..*
* extension 0..0
* value[x] 1..1
* value[x] only code
* valueCode from RDDataUseVS (required)
