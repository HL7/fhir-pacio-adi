/*  The following examples are intended to illustrate the use of ADI Healthcare Agent Coded Powers.
    There are 5 use cases that will reference the link to the example.
    * 1A. LW form with no Healthcare Agent Section in the ADI Composition.
    * 1B. No explicit healthcare agent was appointed. Use Data Absent Reason in ADI Composition healthcare agent t. 
    *  2. Consent has Basic Permits - Consent.provision.action only contains "healthcare decision-making"
    *  3. Permit healthcare decision-making and also explicitly include sharing Physical and Mental Health Information.
    *  4. Permit healthcare decision-making but explicitly exclude consent to deviate from stated goals and preferences.

    Other: All examples will use the same example patient, 
 */

/***************************************************************************** 
   Consent Example 1A: LW form with no Healthcare Agent Section in the ADI Composition.
 *****************************************************************************/
//  ***** TBD - Insert ADI PACP Composition and Consent resource here.
Instance: ConsentExample1A-NoHealthcareAgentAssigned
InstanceOf: ADIPACPComposition
Description: "Consent Example 1A - LW form with no Healthcare Agent Section in the ADI Composition. Note: the emptyReason is represented in the XML or JSON."

* language = #en-US

* extension[composition-clinicaldocument-versionNumber].valueString = "2022-03-29T14:25:34-05:00"
* extension[adi-dataEnterer-extension].valueReference = Reference(Example-Smith-Johnson-Patient1)
* extension[adi-expiration-date-extension].valueDateTime = "2028-03-29T14:25:34-05:00"

* identifier.system = "http://example.org/GoodHealthClinic/id"
* identifier.value = "0-87f37989294a408897aacd1fc5d8fd16"


* status = #final
* type = $LOINC#81334-5 "Patient Personal advance care plan"
* category[clinicalnotecategory] = $LOINC#107903-7 "Clinical note"
* category[advanceDirectiveCategory] = $LOINC#42348-3 "Advance healthcare directives"
* subject = Reference(Example-Smith-Johnson-Patient1)
* date = "2021-03-29T14:25:34-05:00"
* author = Reference(Example-Smith-Johnson-Patient1)
* attester[personal_attester].mode = #personal
* attester[personal_attester].party = Reference(Example-Smith-Johnson-Patient1)
* title = "ConsentExample1A - LW form with no Healthcare Agent Section in the ADI Composition."

* custodian = Reference(Example-Smith-Johnson-OrganizationCustodian1)

* section[advance_directive_source_form].title = "Example Source Form - Betsy Smith-Johnson"
* section[advance_directive_source_form].code = ADITempCS#advance_directive_source_form
* section[advance_directive_source_form].text.status = #additional
* section[advance_directive_source_form].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">
<p>I understand the purpose and effect of this Advance Directive, I agree with everything that is written in this form, and I have made this advance directive knowingly, willingly and after careful deliberation.</p>
</div>"
* section[advance_directive_source_form].extension[ADISourceFormJurisdiction].valueCodeableConcept = $USPSCodes#MI "Michigan"
* section[advance_directive_source_form].entry[0] = Reference(Binary/Example-Stub-SourceForm-Smith-Johnson-Binary)

* section[healthcare_agent].title = "Appointment of a Primary Healthcare Agent and Alternate Healthcare Agents"
* section[healthcare_agent].code = $LOINC#81335-2 "Healthcare Agent"
* section[healthcare_agent].text.status = #additional
* section[healthcare_agent].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"></div>"
* section[healthcare_agent].emptyReason = $HL7ListEmptyReason#unavailable

* section[witness_and_notary].title = "Witnesses and Notary"
* section[witness_and_notary].code = $LOINC#81339-4 "Witness and Notary Document"
* section[witness_and_notary].text.status = #additional
* section[witness_and_notary].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">

<p>I am emotionally and mentally competent to make this uADD.  I understand the purpose and effect of this uADD, I agree with everything that is written in this uADD, and I have made this uADD knowingly, willingly and after careful deliberation.</p>

<table>
    <tbody>
        <tr>
            <td><b>Signature:</b></td>
            <td>Betsy Smith-Johnson</td>
        </tr>
        <tr>
            <td><b>Date:</b></td>
            <td>3/29/2021</td>
        </tr>
    </tbody>
</table>

<p> </p>
<p><b>Statement of Witnesses</b></p>
<p> </p>
<p>I declare that the person who signed this uADD, or who asked another to sign this uADD on his/her behalf, is the individual identified in the document, and he/she did so in my presence or otherwise provided satisfactory proof to me of his/her identity. I believe him/her to be of sound mind and at least 18 years of age. I personally witnessed him/her sign this document or ask the person indicated to do so, or I received proof of his/her identity that I believe is adequate, and I believe that he/she did so voluntarily.  By signing this document as a witness, I certify that I am:</p>
<p> </p>
<ul>
	<li>At least 18 years of age.</li>
	<li>Not related to the person signing this document by blood, marriage or adoption.</li>
	<li>Not a healthcare agent appointed by the person signing this document.</li>
	<li>Not directly financially responsible for that person’s healthcare.</li>
	<li>Not a healthcare provider directly serving the person at this time.</li>
	<li>Not an employee (other than a social worker or chaplain), officer, director, or partner of a healthcare provider (or any parent organization of such healthcare provider) directly serving the person at this time.</li>
	<li>Not aware that I am entitled to or have a claim against the person’s estate.</li>
</ul>

<table>
	<tbody>
		<tr>
			<td><b>Witness Number:</b></td>
			<td></td>
		</tr>
		<tr>
			<td><b>Signature:</b></td>
			<td></td>
		</tr>
		<tr>
			<td><b>Date:</b></td>
			<td></td>
		</tr>
	</tbody>
</table>
</div>"



 /*************************** End of Consent Example 1A *****************************/

 /***************************************************************************** 
   Consent Example 1B: A Person-Authored consent where no explicit healthcare agent was appointed. Uses Data Absent Reason.
 *****************************************************************************/

// Instance: ConsentExample1B-ExplicitNoHealthcareAgentAppointed
// InstanceOf: ADIPACPComposition
// Description: "ADI Consent Example 1 - LW form with no Healthcare Agent Section in the ADI Composition. Note: the emptyReason is represented in the XML or JSON."

// * language = #en-US

// * extension[composition-clinicaldocument-versionNumber].valueString = "2022-03-29T14:25:34-05:00"
// * extension[adi-dataEnterer-extension].valueReference = Reference(Example-Smith-Johnson-Patient1)
// * extension[adi-expiration-date-extension].valueDateTime = "2028-03-29T14:25:34-05:00"

// * identifier.system = "http://example.org/GoodHealthClinic/id"
// * identifier.value = "0-87f37989294a408897aacd1fc5d8fd16"


// * status = #final
// * type = $LOINC#81334-5 "Patient Personal advance care plan"
// * category[clinicalnotecategory] = $LOINC#107903-7 "Clinical note"
// * category[advanceDirectiveCategory] = $LOINC#42348-3 "Advance healthcare directives"
// * subject = Reference(Example-Smith-Johnson-Patient1)
// * date = "2021-03-29T14:25:34-05:00"
// * author = Reference(Example-Smith-Johnson-Patient1)
// * attester[personal_attester].mode = #personal
// * attester[personal_attester].party = Reference(Example-Smith-Johnson-Patient1)
// * title = "ADI Consent Example 1 - LW form with no Healthcare Agent Section in the ADI Composition."

// * custodian = Reference(Example-Smith-Johnson-OrganizationCustodian1)

// * section[advance_directive_source_form].title = "Example Source Form - Betsy Smith-Johnson"
// * section[advance_directive_source_form].code = ADITempCS#advance_directive_source_form
// * section[advance_directive_source_form].text.status = #additional
// * section[advance_directive_source_form].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">
// <p>I understand the purpose and effect of this Advance Directive, I agree with everything that is written in this form, and I have made this advance directive knowingly, willingly and after careful deliberation.</p>
// </div>"
// * section[advance_directive_source_form].extension[ADISourceFormJurisdiction].valueCodeableConcept = $USPSCodes#MI "Michigan"
// * section[advance_directive_source_form].entry[0] = Reference(Binary/Example-Stub-SourceForm-Smith-Johnson-Binary)

// * section[healthcare_agent].title = "Appointment of a Primary Healthcare Agent and Alternate Healthcare Agents"
// * section[healthcare_agent].code = $LOINC#81335-2 "Healthcare Agent"
// * section[healthcare_agent].text.status = #additional
// * section[healthcare_agent].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"></div>"
// * section[healthcare_agent].emptyReason = $HL7ListEmptyReason#unavailable

// // * section[healthcare_agent].entry[+] = Reference(Example-Smith-Johnson-Notary1)
// // * section[healthcare_agent].entry[+] = Reference(Example-Smith-Johnson-HealthcareAgent1)
// // * section[healthcare_agent].entry[+] = Reference(Example-Smith-Johnson-HealthcareAgent2)
// // * section[healthcare_agent].entry[+] = Reference(Example-Smith-Johnson-HealthcareAgentConsent)

// * section[witness_and_notary].title = "Witnesses and Notary"
// * section[witness_and_notary].code = $LOINC#81339-4 "Witness and Notary Document"
// * section[witness_and_notary].text.status = #additional
// * section[witness_and_notary].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">

// <p>I am emotionally and mentally competent to make this uADD.  I understand the purpose and effect of this uADD, I agree with everything that is written in this uADD, and I have made this uADD knowingly, willingly and after careful deliberation.</p>

// <table>
//     <tbody>
//         <tr>
//             <td><b>Signature:</b></td>
//             <td>Betsy Smith-Johnson</td>
//         </tr>
//         <tr>
//             <td><b>Date:</b></td>
//             <td>3/29/2021</td>
//         </tr>
//     </tbody>
// </table>

// <p> </p>
// <p><b>Statement of Witnesses</b></p>
// <p> </p>
// <p>I declare that the person who signed this uADD, or who asked another to sign this uADD on his/her behalf, is the individual identified in the document, and he/she did so in my presence or otherwise provided satisfactory proof to me of his/her identity. I believe him/her to be of sound mind and at least 18 years of age. I personally witnessed him/her sign this document or ask the person indicated to do so, or I received proof of his/her identity that I believe is adequate, and I believe that he/she did so voluntarily.  By signing this document as a witness, I certify that I am:</p>
// <p> </p>
// <ul>
// 	<li>At least 18 years of age.</li>
// 	<li>Not related to the person signing this document by blood, marriage or adoption.</li>
// 	<li>Not a healthcare agent appointed by the person signing this document.</li>
// 	<li>Not directly financially responsible for that person’s healthcare.</li>
// 	<li>Not a healthcare provider directly serving the person at this time.</li>
// 	<li>Not an employee (other than a social worker or chaplain), officer, director, or partner of a healthcare provider (or any parent organization of such healthcare provider) directly serving the person at this time.</li>
// 	<li>Not aware that I am entitled to or have a claim against the person’s estate.</li>
// </ul>

// <table>
// 	<tbody>
// 		<tr>
// 			<td><b>Witness Number:</b></td>
// 			<td></td>
// 		</tr>
// 		<tr>
// 			<td><b>Signature:</b></td>
// 			<td></td>
// 		</tr>
// 		<tr>
// 			<td><b>Date:</b></td>
// 			<td></td>
// 		</tr>
// 	</tbody>
// </table>
// </div>"


/*************************** End of Consent Example 1B *****************************/

/***************************************************************************** 
   Consent Example 2: Consent has Permit "healthcare decision-making". There are only base privileges, no specific permits, and no exclusions.
 *****************************************************************************/

Instance: ConsentExample2-Smith-Johnson-BasePermits
InstanceOf: ADIHealthcareAgentConsentPermit
Description: "Consent Example 2 - Basic Permits - Consent.provision.action only contains 'healthcare decision-making'"
* status = #active
* category = $HL7ConsentCategoryCodes#acd "Advance Directive"
//* category[AdvanceDirective] = $HL7ConsentCategoryCodes#acd "Advance Directive"
* patient = Reference(Example-Smith-Johnson-Patient1)
* dateTime = "2026-11-30"

// * policy.authority = "https://www.michigan.gov"
* policy.uri = "http://example.org/healthcare-agent-policy"  // fictitious policy URL for example

* provision.actor[+].role = $LOINC#75783-1 "Primary healthcare agent [Reported]"
* provision.actor[=].reference = Reference(RelatedPerson/Example-Smith-Johnson-HealthcareAgent1)

* provision.action[+] = $SNOMEDCT#405083000 

* provision.purpose = http://terminology.hl7.org/CodeSystem/v3-ActReason#PWATRNY

/*************************** End of Example 2 *****************************/

/***************************************************************************** 
   Consent Example 3: Consent has Permit "healthcare decision-making". There are only base privileges, no specific permits, and no exclusions.
 *****************************************************************************/

Instance: ConsentExample3-Smith-Johnson-ExtendedPermits
InstanceOf: ADIHealthcareAgentConsentPermit
Description: "Consent Example 3 - Permits healthcare decision-making and also explicitly include sharing Mental Health Information."
* status = #active
* category = $HL7ConsentCategoryCodes#acd "Advance Directive"
//* category[AdvanceDirective] = $HL7ConsentCategoryCodes#acd "Advance Directive"
* patient = Reference(Example-Smith-Johnson-Patient1)
* dateTime = "2026-11-30"

// * policy.authority = "https://www.michigan.gov"
* policy.uri = "http://example.org/healthcare-agent-policy"  // fictitious policy URL for example

* provision.actor[+].role = $LOINC#75783-1 "Primary healthcare agent [Reported]"
* provision.actor[=].reference = Reference(RelatedPerson/Example-Smith-Johnson-HealthcareAgent1)

* provision.action[+] = $SNOMEDCT#405083000 
* provision.action[+] = $LOINC#81344-4 "Healthcare agent authority to inspect and disclose mental and physical health information [Reported]"

* provision.purpose = http://terminology.hl7.org/CodeSystem/v3-ActReason#PWATRNY

/*************************** End of Example 3 *****************************/

/***************************************************************************** 
   Consent Example 4: Permit healthcare decision-making with a nested denial of authority to deviate from stated goals, preferences, and priorities.
 *****************************************************************************/

Instance: ConsentExample4-Smith-Johnson-PermitAndDeny
InstanceOf: ADIHealthcareAgentConsentPermit
Description: "Consent Example 4 - Permits healthcare decision-making and denies authority to deviate from stated goals, preferences, and priorities."
Usage: #example

// * text.status = #additional
// * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">
// <p>I am consenting for my son Charles to be my primary healthcare agent and I am denying him to make decisions that deviate from my stated goals, preferences and priorities.</p>
// </div>"

* status = #active
* category = $HL7ConsentCategoryCodes#acd "Advance Directive"
//* category[AdvanceDirective] = $HL7ConsentCategoryCodes#acd "Advance Directive"
* patient = Reference(Example-Smith-Johnson-Patient1)
* dateTime = "2026-11-30"

// * policy.authority = "https://www.michigan.gov"
* policy.uri = "http://example.org/healthcare-agent-policy"  // fictitious policy URL for example

* provision.actor[+].role = $LOINC#75783-1 "Primary healthcare agent [Reported]"
* provision.actor[=].reference = Reference(RelatedPerson/Example-Smith-Johnson-HealthcareAgent1)

* provision.action[+] = $SNOMEDCT#405083000 
* provision.action[+] = $LOINC#81344-4 "Healthcare agent authority to inspect and disclose mental and physical health information [Reported]"

* provision.purpose = http://terminology.hl7.org/CodeSystem/v3-ActReason#PWATRNY

* provision.provision[0].type = #deny
// * provision.provision[0].actor[0].role = $LOINC#75783-1 "Primary healthcare agent [Reported]"
// * provision.provision[0].actor[0].reference = Reference(RelatedPerson/Example-Smith-Johnson-HealthcareAgent1)
* provision.provision[0].action[+] = $LOINC#81347-7 "Consent for healthcare agent to deviate from stated goals, preferences and priorities [Reported]"

/*************************** End of Example 4 *****************************/

 /* 
  ********* Other Example FHIR resources supporting the above scenarios.
 */
