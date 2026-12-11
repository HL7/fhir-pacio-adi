# pacio-adi

#  Welcome to the PACIO Advance Directive Interoperability (ADI) Implementation Guide Repository


GitHub will automatically trigger a new build whenever a change is commited.

*Note: a build takes 2-3 minutes to complete. You should see a notification at https://chat.fhir.org/#narrow/stream/179297-committers.2Fnotification.
*

### Build locally

Download `publisher.jar` from the [HL7 IG Publisher releases](https://github.com/HL7/fhir-ig-publisher/releases) into `input-cache/`, which Git ignores. Use Publisher 3.0.11 or later with `hl7.fhir.template#current`.

If the home page shows only the build banner, check the Publisher version. Version 3.0.9 writes the language list in an inline script. The current template expects it in the `data-langs` attribute, so the redirect fails. Update the Publisher and rebuild.

Install Java, SUSHI, and Jekyll as described in the [FHIR IG authoring guidance](https://build.fhir.org/ig/FHIR/ig-guidance/using-templates.html).

Run this command from the repository root.

```sh
java -jar input-cache/publisher.jar -ig .
```

Open `output/index.html` to view the guide and `output/qa.html` to review validation results.

### Find your rendered IG automatically available at

https://build.fhir.org/ig/HL7/pacio-adi/

or for pre-ballot 0.1.0 version here:
http://build.fhir.org/ig/HL7/pacio-adi/branches/main/

### To request changes or ask question post on the Zulip at https://chat.fhir.org/#narrow/stream/282785-Advance-Directives
