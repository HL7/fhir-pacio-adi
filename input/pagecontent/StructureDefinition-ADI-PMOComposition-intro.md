Portable medical orders are authored by the provider who legally authenticates the document. The signing provider is represented as an attester (mode=legal). If other care team members are involved in the creation of these types of documents, they may be included as facilitators or contributors to the process. Other care team members who sign the document are represented as attesters (mode=professional). 

The person/patient (or their representative) is required to sign the document and is represented as an attester (mode=personal).

The PMO Composition which is being exchanged or made accessible includes a representation of the completed source form of the document. The source form of the document always is included as a Binary Resource in a section of the composition where section.code = Composition.type.

Medical orders for certain treatment interventions intended to be honored and followed by other care providers are the most essential information to include in machine processable format. All Provider-Authored advance healthcare directive documents include machine readable information about medical orders in the Portable Medical Orders section.

Additional sections of the Composition can be included to represent information about:
* The person’s appointed healthcare agent,
* Administrative information; Completion information; Additional Documentation; Upon death preferences, especially organ donation, and
* Witness and notary information (if that information is required for the specific form being represented to be considered valid.)  
