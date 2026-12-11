Profile: ADIUponDeathPreference
Parent: $USCoreSimpleObservation
Id: ADI-UponDeathPreferences
Title: "ADI Upon Death Preferences"
Description: "This profile represents a person's preferences regarding arrangements or actions to be taken upon their death."

* text 1..1 MS
* status = #final

* category = ADIPreferenceCategoryCS#care-experience-preference
* code 1..1 MS
* code from $VSACUponDeathPreferences (extensible)
* code.text 0..1 MS
* subject 1..1 MS
* subject only Reference($USCorePatient)

* value[x] 1..1 MS
* value[x] only string

