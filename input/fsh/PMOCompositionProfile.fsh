Profile: ADIPMOComposition
Parent: ADICompositionHeader
Id: ADI-PMOComposition
Title: "ADI PMO Composition"
Description: "This Composition profile is used to represent a Provider-Authored portable medical order document. Provider-Authored portable medical order documents are a subset of all types of advance healthcare directive documents. They express portable medical orders that have been established by a licensed practitioner as part of a co-creation approach with the patient or their representative."

* author only Reference($USCorePractitionerRole)
* attester 1..* MS     
* attester.party only Reference($USCorePatient or RelatedPerson or $USCorePractitioner or $USCorePractitionerRole or ADIWitness or ADINotary or ADIPractitionerRole)
* attester.mode = #legal

// fix for FHIR-55633 tying .category and .type to VSAC value sets
* category from $VSACADIAdvanceDirectiveCategories (extensible)
* type from $VSACADIPMODocumentTypes (extensible)

// fix for FHIR-46609: PMO Composition event needs further constraints for facilitators.
// * event.detail only Reference(ADIPMOServiceRequest or ADIParticipantConsent or ADIPMOProcedure)

// modified FHIR-46609 with FHIR-48858 to accommodate slicing in support of ADI faciliator at the PMO Composition Header level.
* event.detail contains pmo-servicerequest 0..* and pmo-healthcareagentconsent 0..* and pmo-procedure 0..*
* event.detail[pmo-servicerequest] only Reference(ADIPMOServiceRequest)
* event.detail[pmo-servicerequest] ^short = "ADI PMO Service Request"
* event.detail[pmo-healthcareagentconsent] only Reference(ADIHealthcareAgentConsent)
* event.detail[pmo-healthcareagentconsent] ^short = "ADI Healthcare Agent Consent"
* event.detail[pmo-procedure] only Reference(ADIPMOProcedure)
* event.detail[pmo-procedure] ^short = "ADI PMO Procedure"


* section ^slicing.discriminator.type = #pattern 
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section ^slicing.ordered = false   // can be omitted, since false is the default
* section ^slicing.description = "Slice based on $this value"

* section 1..*
* section.text 1..1 MS
* section ^slicing.discriminator.type = #pattern 
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section ^slicing.ordered = false   // can be omitted, since false is the default
* section ^slicing.description = "Slice based on code"
* section contains
    portable_medical_orders 1..1 MS and
    completion_information 0..1 and 
    administrative_information 0..1 and
    gpp_upon_death 0..1 and
//    advance_directive_source_form 0..1 and
    additional_documentation 0..1 and
    witness_and_notary 0..1

// ******* Medical Orders Section ********
* section[portable_medical_orders] ^short = "Portable Medical Orders"
* section[portable_medical_orders].extension contains adi-clause-extension named ClauseExtension 0..*
* section[portable_medical_orders].extension[ClauseExtension] ^short = "Section clause, additional instructions, or information"
* section[portable_medical_orders].title 1..1 MS
* section[portable_medical_orders].code 1..1 MS
* section[portable_medical_orders].code = $LOINC#93037-0 "Portable medical order form" // MLT: Invariant contstraint of section.code = Composition.type (JIRA)

* section[portable_medical_orders].entry MS
* section[portable_medical_orders].entry only Reference(ADIPMOServiceRequest) // or ADIPMONoAdditionalRequestObservation)

// TODO: reconsider slicing entry as profile slicing causes a significant operational cost (see https://chat.fhir.org/#narrow/stream/179166-implementers/topic/Slicing.20Composition.20Entries and 
// https://www.hl7.org/fhir/profiling.html profile discriminator type)
* section[portable_medical_orders].entry ^slicing.discriminator.type = #profile 
* section[portable_medical_orders].entry ^slicing.discriminator.path = "resolve()"
* section[portable_medical_orders].entry ^slicing.rules = #open
* section[portable_medical_orders].entry ^slicing.ordered = false   // can be omitted, since false is the default
* section[portable_medical_orders].entry ^slicing.description = "Slice based on $this value"
* section[portable_medical_orders].entry contains
    cardiopulmonary_resuscitation_service_request 0..1 MS and
    initial_treatment_service_request 0..1 MS and
    additional_orders_or_instructions_service_request 0..* MS and
    medically_assisted_nutrition_service_request 0..1 MS and
    medically_assisted_hydration_service_request 0..1 MS

* section[portable_medical_orders].entry[cardiopulmonary_resuscitation_service_request] only Reference(ADIPMOCPRServiceRequest)
* section[portable_medical_orders].entry[initial_treatment_service_request] only Reference(ADIPMOInitialTreatmentServiceRequest)
* section[portable_medical_orders].entry[additional_orders_or_instructions_service_request] only Reference(ADIPMOAdditionalOrdersOrInstructionsServiceRequest)
* section[portable_medical_orders].entry[medically_assisted_nutrition_service_request] only Reference(ADIPMOMedicallyAssistedNutritionServiceRequest)
* section[portable_medical_orders].entry[medically_assisted_hydration_service_request] only Reference(ADIPMOMedicallyAssistedHydrationServiceRequest)

// ******* PMO Completion Information Section ********

* section[completion_information] ^short = "Portable medical order completion information"
* section[completion_information].extension contains adi-clause-extension named ClauseExtension 0..*
* section[completion_information].extension[ClauseExtension] ^short = "Administrative, instructional, and/or legal information"
* section[completion_information].title 1..1 MS
* section[completion_information].code 1..1 MS
* section[completion_information].code = $LOINC#106522-6 // "Portable medical order completion information" // Code is LOINC pre-release as on 11/03/2022 - https://loinc.org/prerelease/
// need to slice on entries. OrderReview has a max of 1 and orders participant has a max of 1

* section[completion_information].entry ^slicing.discriminator.type = #profile
* section[completion_information].entry ^slicing.discriminator.path = "resolve()"
* section[completion_information].entry ^slicing.rules = #open 
* section[completion_information].entry ^slicing.ordered = false
* section[completion_information].entry ^slicing.description = "Slice based on $this value"

* section[completion_information].entry contains
    orders_review 0..* and
    orders_participant 0..* // and
 //   hospice_observation 0..1 and 
 //   hospice_agency 0..1

* section[completion_information].entry[orders_review] only Reference(ADIPMOReviewObservation)
* section[completion_information].entry[orders_participant] only Reference(ADIPMOParticipantObservation)
// * section[completion_information].entry[hospice_observation] only Reference(ADIPMOHospiceObservation)
// * section[completion_information].entry[hospice_agency] only Reference($USCoreOrganization)

// ******* PMO Administration Information Section ********

* section[administrative_information] ^short = "Observations regarding the existence of other advance directive related information"
* section[administrative_information].title 1..1 MS
* section[administrative_information].code 1..1 MS
* section[administrative_information].code = $LOINC#107904-5
// * section[administrative_information].entry only Reference(<enter reference to EmergencyContactInformation>)

* section[administrative_information].entry ^slicing.discriminator.type = #profile
* section[administrative_information].entry ^slicing.discriminator.path = "resolve()"
* section[administrative_information].entry ^slicing.rules = #open 
* section[administrative_information].entry ^slicing.ordered = false
* section[administrative_information].entry ^slicing.description = "Slice based on $this value"

* section[administrative_information].entry contains
    adi_personal_goal 0..* and 
    adi_decisional_capacity 0..1 MS and
    adi_rationale_for_treatment 0..* MS and
    adi_serious_advanced_condition 0..1 MS and
    adi_pmo_hospice_observation 0..1 MS 
//    advance_directive_source_form 0..1 MS  

* section[administrative_information].entry[adi_personal_goal] only Reference(ADIPersonalGoal)
* section[administrative_information].entry[adi_personal_goal] ^short = "ADI Personal Goal"
* section[administrative_information].entry[adi_decisional_capacity] only Reference(ADIDecisionalCapacity)
* section[administrative_information].entry[adi_decisional_capacity] ^short = "ADI Decisional Capacity"
* section[administrative_information].entry[adi_rationale_for_treatment] only Reference(ADIRationaleForTreatment)
* section[administrative_information].entry[adi_rationale_for_treatment] ^short = "ADI Rationale for Treatment"
* section[administrative_information].entry[adi_serious_advanced_condition] only Reference(ADISeriousAdvancedCondition)
* section[administrative_information].entry[adi_serious_advanced_condition] ^short = "ADI Serious Advanced Condition"
* section[administrative_information].entry[adi_pmo_hospice_observation] only Reference(ADIPMOHospiceObservation)
* section[administrative_information].entry[adi_pmo_hospice_observation] ^short = "Hospice or palliative care enrollment"

// mlt_20260317 - moved advance directive source form to its own section in the Composition Header since this is relevant to all types of advance directive documents, not just PMO. --- IGNORE ---
// * section[administrative_information].entry[advance_directive_source_form] only Reference(Binary)
// * section[administrative_information].entry[advance_directive_source_form] ^short = "Advance Directive Source Form"

// ******* GPP Upon Death ************

* section[gpp_upon_death] ^short = "Goals, preferences, and priorities upon death"
* section[gpp_upon_death].title 1..1 MS
* section[gpp_upon_death].code 1..1 
* section[gpp_upon_death].code = $LOINC#81337-8
* section[gpp_upon_death].entry 0..* MS
* section[gpp_upon_death].entry only Reference(ADIPersonalInterventionPreference or ADIPersonalPrioritiesOrganizer or ADIAutopsyObservation or ADIOrganDonationObservation or ADIPersonalGoal or ADIUponDeathPreference)

// ******* Advance Directive Source Form Section ******** // mlt_20260317 - removed based on Punch list discussion with Lisa on 3/13/26.
// * section[advance_directive_source_form] ^short = "Advance directive source form"
// * section[advance_directive_source_form].title 1..1 MS
// * section[advance_directive_source_form].code 1..1 MS
// * section[advance_directive_source_form].code = ADITempCS#advance_directive_source_form
// * section[advance_directive_source_form].entry only Reference(ADISourceFormInformation)

// * obeys Composition-section-code-equals-type // mlt_20260317 - investigate whether we should apply this invariant in a different spot.

// ******* PMO Additional Documentation Section ********

* section[additional_documentation] ^short = "Observations regarding the existence of other advance directive related information"
* section[additional_documentation].title 1..1 MS
* section[additional_documentation].code 1..1 MS
* section[additional_documentation].code = $LOINC#77599-9
* section[additional_documentation].entry only Reference($USCoreObservationADIDocumentation) // fix for FHIR-51827 - replaced US Core equivalent of ADIDocumentationObservation

// ******* PMO Witness and Notary Section ********

* section[witness_and_notary] ^short = "Witness and notary information.  The first witness should be the author of the document."
* section[witness_and_notary] ^definition = "A participant who has assumed the role of Notary and attested to the authenticity of the signers and accuracy of the composition/document."
* section[witness_and_notary].title 1..1 MS
* section[witness_and_notary].code 1..1 MS
* section[witness_and_notary].code = $LOINC#81339-4
* section[witness_and_notary].entry only Reference(ADIHealthcareAgentParticipant)

// *********** Invariants **********

Invariant: Composition-section-code-equals-type
Description: "Composition section code must equal Composition type when section is portable_medical_orders"
Expression: "section.where(code.coding.code = 'portable_medical_orders').exists() implies section.where(code.coding.code = 'portable_medical_orders').code = type"
XPath: "f:section[f:code/f:coding/f:code/@value='portable_medical_orders']/f:code = f:type"
Severity: #error