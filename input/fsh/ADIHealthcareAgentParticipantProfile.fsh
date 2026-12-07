Profile: ADIHealthcareAgentParticipant
Parent: $USCoreRelatedPerson
Id: ADI-HealthcareAgentParticipant
Title: "ADI Healthcare Agent Participant"
Description: "This profile represents a person designated to serve as a healthcare agent. The agent's appointment, priority, and decision-making authority are represented through the associated healthcare agent consent information."

* active MS
* text 1..1 // CONF:4445-33393

* patient 1..1 MS
* patient only Reference($USCorePatient)

* relationship 0..* MS
* relationship from $VSACPersonalAndLegalRelationshipRoleType (extensible)


// Healthcare Agent or Proxy Choices
// Personal And Legal Relationship Role Type

* relationship ^slicing.discriminator.type = #value

* relationship ^slicing.discriminator.path = "$this"
* relationship ^slicing.rules = #open
* relationship ^slicing.ordered = false   // can be omitted, since false is the default
* relationship ^slicing.description = "Slice based on $this value"

* relationship contains healthcare-agent-type 0..* MS
* relationship[healthcare-agent-type] from $VSACPersonalAndLegalRelationshipRoleType (required)
* relationship[healthcare-agent-type] ^short = "The healthcare agent participant's personal or legal relationships."

* relationship contains healthcare-agent-ordinality 0..1 MS
* relationship[healthcare-agent-ordinality] from $VSACHealthcareAgentOrProxyChoices (required)
* relationship[healthcare-agent-ordinality] ^short = "The healthcare agent or proxy roles that individuals commonly designate to empower surrogates to make medical treatment and care decisions when the individual is unable to effectively communicate with medical personnel or requires assistance with decision making."

* name 1..1 MS // CONF:4445-33420
* telecom 1..* MS // CONF:4445-33417
* address MS

