Profile: ADIPMOParticipantObservation
Parent: $USCoreSimpleObservation
Id: ADI-PMOParticipantObservation
Title: "ADI PMO Participant Observation"
Description: "This profile represents information about who participated in the discussion associated with establishing a portable medical order."


// TODO will likely need a variance Request
//* text 1..1 MS
* status = #final
* category = $USCoreCategory#PMO

* code 1..1 MS
* code = $LOINC#100827-5

// * focus 1..1 MS
// * focus only Reference(ADIPMOComposition) // mlt_20260925: Removed ADIPMOComposition reference to avoid a circular reference. (fix for JIRA FHIR-52686)

* value[x] 1..1 MS
* value[x] only CodeableConcept
* valueCodeableConcept from LOINCPOLSTDiscussPartAnswerList (extensible) // other value in valueSet causes an issue with extensible bindings. How to address?

