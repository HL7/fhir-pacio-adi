Profile: ADIPMOServiceRequest
Parent: $USCoreServiceRequest
Id: ADI-PMOServiceRequest
Title: "ADI PMO ServiceRequest"
Description: "This profile sets the base pattern for representing a practitioner authored portable medical order (PMO)."

* ^abstract = true  // this is an abstract profile

* status = #active
* intent = #directive

* category 1..* MS
* code 1..1 MS

* subject 1..1
* subject only Reference($USCorePatient)

* encounter 0..0 // verify no encounter possible
* requester 1..1
* requester only Reference($USCorePractitioner or $USCorePractitionerRole)
* reasonReference only Reference(ADIDocumentReference)  // fix for https://jira.hl7.org/browse/FHIR-52545

* asNeeded[x] 0..1 MS
* asNeeded[x] only CodeableConcept
* asNeeded[x] from $USCoreConditionCode (preferred)
* asNeeded[x] ^definition = "A coded concept identifying the pre-condition that should be present for the patient for whom the treatment intervention pertains prior to performing or not performing the referenced procedure. For example 'no heart beat and not breathing', etc."
* asNeeded[x] ^binding.description = "A coded concept identifying the pre-condition that should be present for the patient for whom the treatment intervention pertains prior to performing or not performing the referenced procedure. For example 'no heart beat and not breathing', etc."
* asNeeded[x] ^comment = "If a single coded concept is not available to express the precondition, represent the precondition as narrative in the asNeededCodableConcept.text element."

Profile: ADIPMOCPRServiceRequest
Parent: ADIPMOServiceRequest
Id: ADI-PMOCPRServiceRequest
Title: "ADI PMO Cardiopulmonary Resuscitation ServiceRequest"
Description: "This profile represents a portable medical order established by a licensed practitioner regarding whether cardiopulmonary resuscitation is to be performed in the event of cardiopulmonary arrest."

* ^experimental = false
* category = $LOINC#100822-6 "Cardiopulmonary resuscitation orders"

* code 1..1 MS
* code from $CardiopulmonaryResuscitationProceduresGrouping (extensible)
* doNotPerform 0..1 MS
* orderDetail 1..1 MS
* orderDetail from $VSACCardiopulmonaryResuscitationOrderOptions (required) 

// ******************************

Profile: ADIPMOInitialTreatmentServiceRequest
Parent: ADIPMOServiceRequest
Id: ADI-PMOInitialTreatmentServiceRequest
Title: "ADI PMO Initial Treatment ServiceRequest"
Description: "This profile represents a portable medical order established by a licensed practitioner specifying the initial approach to treatment when the person requires medical intervention outside the circumstances addressed by a cardiopulmonary resuscitation order."

* extension contains
    adi-trialperiod-extension named ADITrialPeriodExtension 0..1

* ^experimental = false
* category = $LOINC#100823-4 "Initial portable medical treatment orders"
* code 1..1 MS
* code from ADIInitialTreatmentPMOOptionsVS (extensible)
* orderDetail from $VSACADIInitialTreatmentPMOOptions (extensible) // VSAC value set with codes from LOINCPOLSTInitialTxAnswerList (extensible)

* supportingInfo only Reference(ADIPersonalGoal or ADIDocumentReference)

Profile: ADIPMOAdditionalOrdersOrInstructionsServiceRequest
Parent: ADIPMOServiceRequest
Id: ADI-PMOAdditionalOrdersOrInstructionsServiceRequest
Title: "ADI PMO Additional orders or instructions ServiceRequest"
Description: "This profile represents additional orders or instructions established by a licensed practitioner as part of a portable medical order."

* extension contains
    adi-trialperiod-extension named ADITrialPeriodExtension 0..1

* ^experimental = false
* category = $LOINC#100824-2 "Additional portable medical orders or instructions"
* code 1..1 MS
* code from $VSACADIAdditionalPMOProcedures (extensible)
* orderDetail from $VSACADIAdditionalPMOProceduresGrouping (extensible)

Profile: ADIPMOMedicallyAssistedNutritionServiceRequest
Parent: ADIPMOServiceRequest
Id: ADI-PMOMedicallyAssistedNutritionServiceRequest
Title: "ADI PMO Medically Assisted Nutrition Service Request"
Description: "This profile represents a portable medical order established by a licensed practitioner regarding the provision of medically assisted nutrition."

* extension contains
    adi-trialperiod-extension named ADITrialPeriodExtension 0..1

* ^experimental = false
* category = $LOINC#100825-9 "Medically assisted nutrition orders"
* code 1..1 MS
* code from $VSACADIMedicallyAssistedNutritionOrderOptions (extensible) // LOINCPOLSTMedAssistNutrAnswerList 
* orderDetail from $VSACADIMedicallyAssistedNutritionOrderOptionsGrouping (extensible)

Profile: ADIPMOMedicallyAssistedHydrationServiceRequest
Parent: ADIPMOServiceRequest
Id: ADI-PMOMedicallyAssistedHydrationServiceRequest
Title: "ADI PMO Medically Assisted Hydration Service Request"
Description: "This profile represents a portable medical order established by a licensed practitioner regarding the provision of medically assisted hydration."

* extension contains
    adi-trialperiod-extension named ADITrialPeriodExtension 0..1

* ^experimental = false
* category = ADITempCS#pmo-medically-assisted-hydration-service-request "Medically assisted hydration order"
* code 1..1 MS // TO DO: create valueset of hydration orders with an extensible binding.
