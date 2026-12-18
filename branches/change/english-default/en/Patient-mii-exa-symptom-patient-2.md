# Beispiel-Patientin (synthetisch) - MII IG Symptom v2027.0.0

## Example Patient: Beispiel-Patientin (synthetisch)

-------

**English**

-------

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

Erika Musterfrau-Testpatientin (no stated gender), DoB: 1970-01-01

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
  "name" : [{
    "family" : "Musterfrau-Testpatientin",
    "given" : ["Erika"]
  }],
  "birthDate" : "1970-01-01"
}

```
