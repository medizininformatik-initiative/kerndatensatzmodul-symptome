// Minimal synthetic patients and encounters that the example Observations and Conditions refer to.

RuleSet: ExampleIdentifier(uuid)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:{uuid}"

Instance: mii-exa-symptom-patient-1
InstanceOf: Patient
Usage: #example
Title: "Beispiel-Patient (synthetisch)"
Description: "Synthetischer Minimal-Patient, auf den die Beispiel-Observations dieses Moduls verweisen. Kein realer Patientenbezug."
* insert TestDataLabel
* name.family = "Mustermann-Testpatient"
* name.given = "Max"
* birthDate = "1970-01-01"

Instance: mii-exa-symptom-patient-2
InstanceOf: Patient
Usage: #example
Title: "Beispiel-Patientin (synthetisch)"
Description: "Synthetische Minimal-Patientin, auf die das Beispiel der Condition dieses Moduls verweist. Kein realer Patientenbezug."
* insert TestDataLabel
* name.family = "Musterfrau-Testpatientin"
* name.given = "Erika"
* birthDate = "1970-01-01"

// The encounters conform to MII PR Fall KontaktGesundheitseinrichtung (Basis 2027.0.0).
// The profile is not declared, because this module does not depend on Basis.
Instance: mii-exa-symptom-encounter-1
InstanceOf: Encounter
Usage: #example
Title: "Beispiel-Kontakt 1 (synthetisch)"
Description: "Synthetischer ambulanter Kontakt. Bezug: Funktionsassessments."
* insert TestDataLabel
* identifier.type = http://terminology.hl7.org/CodeSystem/v2-0203#VN
* identifier.system = "https://www.charite.de/fhir/sid/aufnahmenummer"
* identifier.value = "SYMPTOM-1"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB "ambulatory"
* subject = Reference(Patient/mii-exa-symptom-patient-1)
* period.start = "2026-03-10T09:30:00+01:00"
* period.end = "2026-03-10T11:00:00+01:00"

Instance: mii-exa-symptom-encounter-2
InstanceOf: Encounter
Usage: #example
Title: "Beispiel-Kontakt 2 (synthetisch)"
Description: "Synthetischer ambulanter Kontakt. Bezug: Beispiele zu Brustschmerz, Blutdruck und Arachnodaktylie."
* insert TestDataLabel
* identifier.type = http://terminology.hl7.org/CodeSystem/v2-0203#VN
* identifier.system = "https://www.charite.de/fhir/sid/aufnahmenummer"
* identifier.value = "SYMPTOM-2"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB "ambulatory"
* subject = Reference(Patient/mii-exa-symptom-patient-1)
* period.start = "2026-11-30T09:00:00+01:00"
* period.end = "2026-11-30T10:30:00+01:00"

Instance: mii-exa-symptom-encounter-3
InstanceOf: Encounter
Usage: #example
Title: "Beispiel-Kontakt 3 (synthetisch)"
Description: "Synthetischer ambulanter Kontakt. Bezug: Condition zur Vitreoretinochoroidopathie."
* insert TestDataLabel
* identifier.type = http://terminology.hl7.org/CodeSystem/v2-0203#VN
* identifier.system = "https://www.charite.de/fhir/sid/aufnahmenummer"
* identifier.value = "SYMPTOM-3"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB "ambulatory"
* subject = Reference(Patient/mii-exa-symptom-patient-2)
* period.start = "2023-10-30T10:00:00+01:00"
* period.end = "2023-10-30T11:00:00+01:00"
