Profile: ADIAutopsyObservation
Parent: $USCoreSimpleObservation
Id: ADI-AutopsyObservation
Title: "ADI Autopsy Observation"
Description: "This profile represents a person's preferences regarding an autopsy after death."  // mlt_20260921: added the note to fix FHIR-51596.

* text 1..1 MS
* status = #final
* code = $LOINC#75782-3 "Thoughts regarding autopsy Narrative - Reported"
* subject 1..1 MS
* subject only Reference($USCorePatient)

* value[x] 1..1 MS
* value[x] only CodeableConcept or string
* note 0..1 MS
