Profile: ADIProvenance
// Does this need to derive from US Core DocumentReference? If so, need to review the requirements below and remove incompatible or redundant requirements
Parent: $USCoreProvenance
Id: ADI-Provenance
Title: "ADI Provenance"
Description: "This profile represents provenance information associated with the retrieval and sharing of advance healthcare directive information, supporting traceability of the parties involved in those activities. The profile does not currently constrian what activities need to be tracked for this use case. Implementers may explore providing traceability for who has retrieved an advance healthcare document (and when) as well as who created or updated the status of a document (and when). Note:  Use of the Provenance Resource to represent signature information is a future consideration."

* agent contains
    ProvenanceAssembler 0..1 MS

* agent[ProvenanceAssembler].type 1..1 MS 
* agent[ProvenanceAssembler].type = $HL7ProvenanceParticipantType#assembler

* target only Reference(ADIPMOComposition)

* agent.role from $HL7DegreeLicenseCertificate (extensible)
* agent[ProvenanceAuthor].role from $HL7DegreeLicenseCertificate (extensible)
* agent[ProvenanceTransmitter].role from $HL7DegreeLicenseCertificate (extensible)


* signature 0..1 MS

// TODO US Core provenance does not allow provenance agent.who of a device

* insert ADIProvenanceDescriptions


RuleSet: ADIProvenanceDescriptions
* agent[ProvenanceAssembler] ^short = "Indicates the name of the system used to assemble the person's original advance care planning information into a document for exchange."
