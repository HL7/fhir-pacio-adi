// ********* Invariants *******************

Invariant: comp-section-code-equals-type
Description: "Composition.section.code SHALL be equal to Composition.type"
Severity: #error
Expression: "section.code = type"

Invariant: obs-data-absent-reason-required
Description: "The ADI Documentation Absent Reason extension SHALL be present when Observation.valueCodeableConcept contains SNOMED CT code 373067005."
Severity: #error
Expression: "value.coding.where(system = 'http://snomed.info/sct' and code = '373067005').exists() implies extension.where(url = 'http://hl7.org/fhir/us/pacio-adi/StructureDefinition/adi-documentation-absent-reason').exists()"


Invariant: HCA-section-cardinality
Description: "If the PACP Composition document type is equal to Power of attorney (64298-3), Patient Personal advance care plan (81334-5), or Power of attorney and Living will (92664-2), then the PACP Composition requires one and only one healthcare agent section slice with code = 81335-2 (Patient Healthcare agent)"
Expression: "(type.coding.where(code = '64298-3').exists().not() and type.coding.where(code = '81334-5').exists().not() and type.coding.where(code = '92664-2').exists().not()) or section.where(code.coding.where(code = '81335-2').exists()).count() = 1"
Severity:   #error

Invariant: HCA-section-emptyReason-required
Description: "section[healthcare_agent].emptyReason is required if section[healthcare_agent] is present and there are no entries."
// Expression: "section.where(code.coding.where(code = '81335-2')).exists().not() or section.where(code.coding.where(code = '81335-2')).entry.count() > 0 or section.where(code.coding.where(code = '81335-2')).emptyReason.exists()"
// Expression: "section.code.coding.where(code = '81335-2').exists().not() or section.code.coding.where(code = '81335-2').count() > 0 or section.emptyReason.exists()"
Expression: "section.where(code.coding.where(code = '81335-2').exists()).exists().not() or section.where(code.coding.where(code = '81335-2').exists()).entry.count() > 0 or section.where(code.coding.where(code = '81335-2').exists()).emptyReason.exists()"
Severity:   #error

Invariant: HCA-consent-category
Description: "Category must have a ConsentCategory of 'acd'"
Expression: "category.coding.where(code = 'acd').exists()"
Severity:   #error

Invariant: HCA-provision-purpose
Description: "Provision purpose must have a purpose of 'PWATRNY'"
Expression: "provision.purpose.exists().not() or provision.purpose.where(code = 'PWATRNY').exists()"
Severity:   #error
