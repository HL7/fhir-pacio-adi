<!--
<blockquote class="stu-note">
    <p>
    This is a preliminary draft of STU2, which includes support for portable medical orders (PMO) for life-sustaining treatment building upon STU1, which supported only Person-Authored Advance Directives documents. Future versions of this IG will address encounter-centric patient instructions.
    </p>
</blockquote>
-->
### Introduction 

This ADI Implementation Guide (IG) describes how to use existing HL7 FHIR standards to create, update, share, verify, and exchange information about an individual's advance healthcare goals, preferences, and priorities for care in the event the individual is unable to communicate this information to medical teams for themselves due to a health crisis.  The term "advance healthcare directive" in this IG does not refer to a specific form, document, or method of memorializing advance healthcare directives, but is instead representative of an over-arching category.

Advance healthcare directives can be categorized into three types of information.  The current version of this guide addresses Person-Authored medical Advance Healthcare Directive Information and Provider-Authored PMO.

Included in the content for this FHIR IG as part of Person-Authored advance directives are jurisdictional advance directives such as living wills and durable medical power of attorney documents, as well as the more detailed and personalized documents known as advance care plans.  Along with documentation of a person's care experience and treatment intervention preferences, a person's consent information attesting to their designation of an individual, or individuals, to serve as their healthcare agent or surrogate is also found in this IG.

Included in the content for this FHIR IG as a part of PMOs are jurisdictional advance healthcare directive documents commonly known as POLST, MOLST, and other derivatives of those terms as well as another category of practitioner-authored documents known as Do Not Resuscitate (DNR), Out of Hospital DNR, Do Not Hospitalize (DNH), and other derivatives of those terms.

Subsequent versions of this guide will address another type of Person-Authored Advance Healthcare Directives for behavioral health, known as Mental Health or Psychiatric Advance Directives (MHAD).  It will also address Encounter-Centric Patient Instructions where prohibitions and obligations are captured by the medical team that are stated or issued by the patient, which only apply to that encounter.

### Background

Advance healthcare directive interoperability is a complex area involving many stakeholders. This implementation guide (IG) is sponsored by the HL7 Patient Empowerment Work Group and co-sponsored by Patient Care, Orders & Observations, and Community Based Care and Privacy. The Post-Acute Care Interoperability (PACIO) Community has adopted this project as a critical use case supporting person-centered care and improved care transitions. PACIO is supported by MITRE, the Centers for Medicare & Medicaid Services (CMS), the Assistant Secretary for Technology Policy (ASTP), and numerous clinical, technical, and industry stakeholders.

This IG defines two document profiles consistent with the FHIR Clinical Documents profile:

- Person-Authored Advance Healthcare Directives: Support health agent appointments, personal health goals, care experience preferences, treatment intervention preferences (living wills), upon-death preferences, and mental health advance directives.

- Provider-Authored Advance Healthcare Directives: Support portable medical orders.

These profiles build upon earlier work supporting advance healthcare directive exchange using CDA. The FHIR and CDA document representations have been developed in alignment, with both formats supporting the document creation and update use cases addressed in this IG.

For additional information about advance healthcare directive interoperability and the content types within scope, refer to the General Guidance section of this IG.

### Project Need

Systems used to create and update person-generated and practitioner-generated advance healthcare directives through person-directed and practitioner-directed processes need a say for individuals to communicate information about their advance medical care goals, preferences, and priorities. 

Individuals need a way to generate and update information related to their advance healthcare directives so that their current preferences can inform provider-generated care plans.

Practitioners need a way to generate and record new information related to their patients' advance healthcare directives so that their current preferences for care and treatment can inform provider-generated care plans.

Interoperable exchange of the advance healthcare directive documentation supports more effective sharing of/access to this information across transitions of care, while also enabling medical teams to create person-centered care plans that align with a person's values, goals of care, treatment intervention preferences, and the experience of receiving care when a person can not communicate for themselves in an emergency or during a health crisis.


### External drivers

This Implementation Guide (IG) was initially developed during the early stages of the COVID-19 pandemic, when healthcare systems across the nation and around the world were under unprecedented strain. High patient volumes, increased acuity, workforce shortages, and limited resources challenged the healthcare system's ability to deliver personalized care. Many patients required mechanical ventilation, and healthcare professionals worked under extraordinary circumstances to triage and treat patients as quickly as possible, often without the opportunity to understand each person's individual goals, preferences, and priorities for care. The narrative below illustrates a situation in which having an advance healthcare directive in place and readily accessible could make a meaningful difference in a person's care experience.

Never before had the availability of verifiable, digitally accessible advance healthcare directive information and documents been so essential to the delivery of care. Older adults residing in skilled nursing facilities, assisted living communities, and other senior living settings experienced prolonged isolation to reduce the risk of contracting or spreading COVID-19. Individuals requiring medical attention often experienced transitions of care without a family member or personal advocate to help communicate their treatment preferences, participate in care decisions, or simply remain at their side. Concerns about the potential transmission of the virus through the handling of paper advance healthcare directive documents further complicated transitions of care and the communication of important treatment preferences. These circumstances contributed to feelings of disempowerment, isolation, and disconnection at a time when individuals were particularly vulnerable.

The experiences of the pandemic reinforced the importance of understanding and honoring a person's goals, preferences, and priorities as essential elements of person-centered care. Modernizing the healthcare system's ability to capture, communicate, and make this information accessible is fundamental to achieving the level of personalized care that patients and families desire, healthcare professionals strive to deliver, and regulators and payers increasingly seek to support.

Advances in technology, growing consumer expectations for personalized care, and healthcare professionals' commitment to delivering goal-concordant care have brought the seamless digital accessibility of advance healthcare directive information to the forefront of healthcare interoperability priorities. Evolving health data requirements and quality measurement initiatives, including the United States Core Data for Interoperability (USCDI), the Healthcare Effectiveness Data and Information Set (HEDIS), and Centers for Medicare & Medicaid Services (CMS) quality measures, further reinforce the need for standards that enable advance healthcare directive information to be consistently represented, reliably exchanged, and meaningfully used across healthcare settings.

### Audience/Expected Users
<p>
The audience for this IG includes architects and developers of healthcare information technology (HIT) systems in the US Realm that exchange clinical and non-clinical data. Business analysts and policy managers can also benefit from a basic understanding of the use of FHIR profiles across multiple implementation use cases. Finally, Quality Reporting Agencies, Standards Development Organizations (SDOs), Payors, Providers and Patients will benefit from this IG.
</p>

### About the PACIO Project
<p>
The PACIO Project is a collaborative effort to advance interoperable health data exchange between post-acute care (PAC) and other providers, patients, and key stakeholders across health care and to promote health data exchange in collaboration with policy makers, standards organizations, and industry through a consensus-based approach.
</p>
<p>
The primary goal of the PACIO Project is to establish a framework for the development of Fast Healthcare Interoperability Resources (FHIR) technical implementation guides and reference implementations that will facilitate health data exchange through standards-based use case-driven application programming interfaces (APIs).
</p>


### How to Read this Guide
This Guide is divided into several pages which are listed at the top of each page in the menu bar.

- [**Home:**](index.html) The home page provides the introduction and background information to set context for the use of the HL7 FHIR® ADI Implementation Guide.
- [**Table of Contents:**](toc.html) A list of the narrative pages and FHIR artifacts in the IG.
- **General Guidance:** These pages provide overall guidance in using the profiles and transactions common to all ADI content types.
  - [*Content Type Overview:*](content_type_overview.html) Content types provide a clear distinction for the two types of advance directive information. A detailed description of each type is provided.
  - [*Document Lifecycle:*](document_lifecycle.html) Document management principles for handling documents over their full lifetime including persistent identity, document status, and metadata indexing for document discovery.
  - [*System Use Cases:*](system_use_cases.html) A use case is a list of technical actions or event steps typically defining the interactions between a role and a system to achieve a goal. The actor can be a human or other external system. Technical scenarios that describe systems interactions between technical actors to implement the use case.
  - [*Formal Specification:*](formal_specification.html) Information about conformance to the guide including Must Support requirements, document signatures, and document workflow.
  - [*Security, Privacy, and Consent:*](security_privacy_consent.html) General security requirements and recommendations for HL7 FHIR® ADI Implementation Guide actors, including authentication, authorization, and logging requirements and guidance.
  - [*Signatures:*](signatures.html) Fundamentals on the need for signatures on advance healthcare directive documents and the differences between electronic and digital signatures.
  - [*Search Parameters:*](search_parameters.html) A listing of the supported search parameters for FHIR Resources profiled in this IG.
  - [*Key Terms and Acronyms:*](key_terms_and_acronyms.html) A glossary of relevant terms described in advance directives.
- **Person-Authored:** These sections provide the use cases and additional guidance specific to Person-Authored advance care plan (Personal ACP) and mental health advance directive (MHAD) documents:
  - [*Person-Authored Document Workflow*](pacp_workflow.html) 
  - [*Person-Authored Advance Care Plan (PACP) Guidance*](pacp_guidance.html) 
  - [*Mental Health Advance Directive (MHAD) Guidance*](mhad_guidance.html) 
- **Provider-Authored:** These sections provide the use cases and additional guidance specific to portable medical order (PMO) documents.
  - [*Provider-Authored Document Workflow*](pmo_workflow.html)
  - [*Portable Medical Order (PMO)*](pmo_guidance.html)
- **Artifacts:** These sections provide detailed descriptions and formal definitions for all the FHIR artifacts defined in this guide.
  - [*Profiles By Resource Type*](artifact_resource_type.html) A categorization of ADI profiles by their FHIR resource type.
  - [*Artifacts Summary:*](artifacts.html) A list of the FHIR artifacts defined as part of this implementation guide, categorized by FHIR behaviors, structures, terminology, and examples.
  - [*Capability Statement:*](artifacts.html?categories=Behavior%3A%20Capability%20Statements#table) Defines the specific capabilities that different types of systems need to support to comply with this implementation guide. Systems conforming to this implementation guide are expected to declare conformance to one or more of the included capability statements.
  - [*Structures - Resource Profiles:*](artifacts.html?categories=Structures%3A%20Resource%20Profiles#table) This section lists the set of Profiles that are defined in this guide to exchange advance directive information. Each linked Profile page includes a narrative introduction and a formal definition.
  - [*Structures - Extensions:*](artifacts.html?categories=Structures%3A%20Extension%20Definitions#table) This section lists the set of Extensions that are defined in this guide that are used by the IG-defined profiles. Each linked Extension page includes a formal definition.
  - [*Terminology - Value Sets:*](artifacts.html?categories=Terminology%3A%20Value%20Sets#table) This section lists the value sets and code system defined for HL7 FHIR® ADI Implementation Guide profiles.
  - [*Terminology - Local Code Systems:*](artifacts.html?categories=Terminology%3A%20Code%20Systems#table) This section lists temporary local codes assigned to a value set when no specific ADI term is available for semantic representation. Formal requests are submitted to standard terminology organizations, such as LOINC or SNOMED, for new term assignment. Once the standard code is assigned and available, it will replace the temporary local code.
  - [*Examples - Example Instances:*](artifacts.html?categories=Example%3A%20Example%20Instances#table) The section contains an inventory of FHIR instances that conform to specific profiles of this guide.
- [**Examples:**](examples_summary.html) This section provides comprehensive user stories and supporting examples.
- [**Change Log:**](change_log.html) A summary of PACIO ADI FHIR IG changes and IG fixes.
- [**Downloads:**](downloads.html) Links to downloadable artifacts.

### Authors and Contributors

* Maria Moen - MyDirectives
* Lisa Nelson - MyDirectives
* Dave Hill - Global Alliant
* Yolanda Liu - MITRE Corporation
* May Terry - MITRE Corporation

### Cross Version Analysis

{% include cross-version-analysis.xhtml %}

### Package Dependencies

{% include dependency-table.xhtml %}

### Intellectual Property Considerations

{% include ip-statements.xhtml %}
