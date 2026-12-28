# Beispiel-Kontakt 2 (synthetisch) - MII IG Symptom v2027.0.0

## Example Encounter: Beispiel-Kontakt 2 (synthetisch)

-------

**English**

-------

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**identifier**: Visit number/F_20261130_001

**status**: Finished

**class**: [ActCode: AMB](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-AMB) (ambulatory)

**subject**: [Max Mustermann-Testpatient (official) Male, DoB: 1970-01-01 ( Medical record number: SYMPTOM-PAT-1 (use: usual))](Patient-mii-exa-symptom-patient-1.md)

**period**: 2026-11-30 09:00:00+0100 --> 2026-11-30 10:30:00+0100



## Resource Content

```json
{
  "resourceType" : "Encounter",
  "id" : "mii-exa-symptom-encounter-2",
  "meta" : {
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "identifier" : [{
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
        "code" : "VN"
      }]
    },
    "system" : "https://www.charite.de/fhir/sid/aufnahmenummer",
    "value" : "F_20261130_001"
  }],
  "status" : "finished",
  "class" : {
    "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
    "code" : "AMB",
    "display" : "ambulatory"
  },
  "subject" : {
    "reference" : "Patient/mii-exa-symptom-patient-1"
  },
  "period" : {
    "start" : "2026-11-30T09:00:00+01:00",
    "end" : "2026-11-30T10:30:00+01:00"
  }
}

```
