Profile: ADIPractitionerRole
Parent: $USCorePractitionerRole
Id: ADI-PractitionerRole
Title: "ADI Practitioner Role"
Description: "This profile represents the role of a healthcare professional involved in a person's advance care planning, including a professional serving in a supervisory capacity."

* code 1..1 MS
  * ^binding.extension.url = $additional-binding
  * ^binding.extension.extension[0].url = "valueSet"
  * ^binding.extension.extension[=].valueCanonical = $ADIPractitionerRoleVS
  * ^binding.extension.extension[+].url = "purpose"
  * ^binding.extension.extension[=].valueCode = #extensible
  * ^binding.extension.extension[+].url = "documentation"
  * ^binding.extension.extension[=].valueMarkdown = "Practitioners in a supervisory role."
