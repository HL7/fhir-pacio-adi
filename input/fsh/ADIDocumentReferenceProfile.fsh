Profile: ADIDocumentReference
Parent: $USCoreADIDocumentReference
Id: ADI-DocumentReference
Title: "ADI Document Reference"
Description: "This profile defines constraints that represent the information needed
to register an advance healthcare directive document on a FHIR server."

* identifier MS
* identifier ^short = "Contains a specialized identifier for the setId used to identify a specific logical document."
* status MS
* status.extension contains
    adi-document-revoke-status named DocumentRevokeStatus 0..1 MS 
* type 1..1 MS
* type from $VSACADIDocumentTypesGrouper (extensible) // fix for FHIR-55633 tying .category and .type to VSAC value sets and replacing the slice fix from FHIR-36962.


* contained ^short = "Used to communicate the DocumentReference for a superseded document referenced in DocumentReference.relatesTo.target."

* authenticator 0..0 // mlt20261104: removed authenticator and made cardinality 0..0 per mmoen (FHIR-59777)
// * authenticator only Reference($USCorePractitioner or $USCoreOrganization or ADIPractitionerRole)
// * authenticator ^short = "The attester or authenticator of the advance directive."
// * authenticator ^comment = "This role is equivalent to the Composition.attester.party element."

* description ^short = "the associated document title(s) in the description is a best practice that improves searchability."

* context.encounter ^short = "An encounter where the associated document was considered relevant."

* context.period ^short = "the span of time that is relevant for the advance healthcare document"
* context.period ^comment = "Describes the span of time that is relevant for the advance healthcare document.  i.e. period.start equals document.content.creation, period.end equals document expiration date or omit period.end if no expiration date"

// Ensure format element is present and constrained appropriately
// * format MS
// * format ^short = "Format/content rules for the document"
// * format ^definition = "An identifier of the document encoding, structure, and template that the document conforms to beyond the base format indicated in the mimeType."


* date 1..1 MS
* category 1..* MS
* category from $VSACADIAdvanceDirectiveCategories (extensible) // fix for FHIR-55633 tying .category and .type to VSAC value sets
* subject 1..1 MS
* subject only Reference($USCorePatient)
* date MS
* author MS
* author only Reference($USCorePractitionerRole or $USCoreOrganization or $USCorePatient)
* custodian MS
* custodian only Reference($USCoreOrganization)
* content MS
* content.attachment MS
* content.attachment.contentType 1..1 MS
* content.attachment.data MS
* content.attachment.url MS
* content.attachment.creation 1..1 MS
* content.format MS
* context MS
* context.encounter MS
* context.encounter only Reference($USCoreEncounter)
* context.period MS

// * docStatus from ADIDocumentReferenceStatusVS (required) // fix for FHIR-46153

* docStatus from http://hl7.org/fhir/us/pacio-adi/ValueSet/ADICompositionStatusVS (required)

* extension contains
    adi-docVersionNumber-extension named DocumentReferenceVersionNumber 0..1 MS
// These are from the mapping document and are likely not the intended final short descriptions
RuleSet: ADIDocumentReferenceShortDescriptions
* type ^short = "Advance Directive Categories"
* subject ^short = "Patient"

