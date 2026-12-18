# Beispiel-Patientin (synthetisch) - MII IG Symptom v2027.0.0

## Example Patient: Beispiel-Patientin (synthetisch)

-------

**English**

-------

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

Erika Musterfrau-Testpatientin (official) Female, DoB: 1970-01-01 ( Medical record number: SYMPTOM-PAT-2 (use: usual))

-------



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "mii-exa-symptom-patient-2",
  "meta" : {
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "identifier" : [{
    "use" : "usual",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "MR"
      }]
    },
    "system" : "https://www.charite.de/fhir/sid/patienten",
    "value" : "SYMPTOM-PAT-2",
    "assigner" : {
      "identifier" : {
        "system" : "https://www.medizininformatik-initiative.de/fhir/core/CodeSystem/core-location-identifier",
        "value" : "Charité"
      },
      "display" : "Charité – Universitätsmedizin Berlin"
    }
  }],
  "name" : [{
    "use" : "official",
    "family" : "Musterfrau-Testpatientin",
    "given" : ["Erika"]
  }],
  "gender" : "female",
  "birthDate" : "1970-01-01"
}

```
