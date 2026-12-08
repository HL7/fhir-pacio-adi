Profile: ADICompositionHeader
Parent: $ClinicalDocumentComposition
Id: ADI-Composition-Header
Title: "ADI Composition Header"
Description: "This abstract profile defines common document header constraints for advance healthcare directive compositions, including versioning and document identification information, subject identification, authorship, attestation, and other document-level context."

* ^abstract = true 
* language 1..1 MS

// * extension[composition-clinicaldocument-versionNumber] 1..1 MS // MLT_20250729 - this standard extension is now deprecated. We need another way to version. Remove for now and revisit after Ballot.
* extension contains
  //  adi-jurisdiction-extension named Jurisdiction 0..* and 
  //    http://hl7.org/fhir/us/core/StructureDefinition/us-core-jurisdiction named Jurisdiction 0..* and  // fix for FHIR-49201. mlt_update 20260807 - ticket retracted after review with LNelson on 8/1/26 where only ADIDocumentReference needs the extension. Composition jurisdiction extension is applied at the AD source form section level.
    adi-dataEnterer-extension named DataEntererExtension 0..1 and
    adi-informant-extension named InformantExtension 0..* and
  //  adi-informationRecipient-extension named InformationRecipientExtension 0..* MS and
    adi-healthcareAgentParticipant-extension named ParticipantExtension 0..* and
    adi-performer-extension named PerformerExtension 0..* and
    adi-clause-extension named ClauseExtension 0..* and
    adi-document-revoke-status named DocumentRevokeStatus 0..1 MS

* language 1..1 MS
* identifier 1..1 MS

*  status from ADICompositionStatusVS (required) // fix for FHIR-46153

* type MS
* type from $VSACADIDocumentTypesGrouper (extensible) // fix for FHIR-55633 tying .category and .type to VSAC value sets

// * category = $LOINC#42348-3 "Advance healthcare directives"
// * category from $VSACADIAdvanceDirectiveCategories (extensible) // fix for FHIR-55633 tying .category and .type to VSAC value sets
* category contains advanceDirectiveCategory 1..1 MS
* category[advanceDirectiveCategory] from $VSACADIAdvanceDirectiveCategories (extensible)
* category[advanceDirectiveCategory] = $LOINC#42348-3 "Advance healthcare directives"

* subject 1..1 MS
* subject only Reference($USCorePatient)

* encounter only Reference($USCoreEncounter)
* date MS
* author MS
* author only Reference($USCorePractitioner or $USCorePractitionerRole or PractitionerRole or $USCorePatient or Device or RelatedPerson)
* title MS
* confidentiality 0..0

* custodian 1..1 MS
* custodian only Reference($USCoreOrganization)

// * relatesTo.extension contains adi-document-reference-extension named ADIDocumentReferenceExtension 0..* MS

* event.code = ADITempCS#acp-services "Advance care planning services"
* event.detail ^slicing.discriminator.type = #profile
* event.detail ^slicing.discriminator.path = "resolve()"
* event.detail ^slicing.rules = #open
* event.detail ^slicing.description = "Slice based on the reference profile and code pattern"

* event.detail contains adiFacilitator 0..1
* event.detail[adiFacilitator] only Reference(ADIFacilitator)
* event.detail[adiFacilitator] ^short = "ADI Facilitator"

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
    advance_directive_source_form 1..1 MS

// ******* Advance Directive Source Form Section ********
* section[advance_directive_source_form].extension contains adi-jurisdiction-extension named ADISourceFormJurisdiction 0..1 MS
* section[advance_directive_source_form] ^short = "Advance directive source form"
* section[advance_directive_source_form].title 1..1 MS
* section[advance_directive_source_form].code 1..1 MS
* section[advance_directive_source_form].code = ADITempCS#advance_directive_source_form
* section[advance_directive_source_form].entry only Reference(ADISourceFormInformation)

* section.extension contains adi-expiration-date-extension named ExpirationDateExtension 0..1
        
// need to add notes on which attester roles there are. Change name of personal_attester to witness_attester professional_attester to notary_attester
// Need to add an extension with a code that explains the role, witness or notary. Others?


