# Beispiel-Patient (synthetisch) - MII IG Symptom v2027.0.0

## Beispiel Patient: Beispiel-Patient (synthetisch)

-------

**German**

-------

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

Max Mustermann-Testpatient (no stated gender), DoB: 1970-01-01

-------



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "mii-exa-symptom-patient-1",
  "meta" : {
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "name" : [{
    "family" : "Mustermann-Testpatient",
    "given" : ["Max"]
  }],
  "birthDate" : "1970-01-01"
}

```
