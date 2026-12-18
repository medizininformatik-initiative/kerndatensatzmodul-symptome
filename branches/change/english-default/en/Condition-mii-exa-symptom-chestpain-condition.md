# Beispiel Condition (wiederkehrender Brustschmerz) - MII IG Symptom v2027.0.0

## Example Condition: Beispiel Condition (wiederkehrender Brustschmerz)

-------

**English**

-------

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**Condition Asserted Date**: 2026-11-30

**identifier**: [Uniform Resource Identifier (URI)](http://terminology.hl7.org/7.1.0/NamingSystem-uri.html)/urn:uuid:b3341aca-355f-4134-a0e6-639da06b908f

**clinicalStatus**: Active

**verificationStatus**: Confirmed

**category**: Problem List Item

**severity**: Moderate severity

**code**: Chest pain

**bodySite**: Thoracic structure

**subject**: [Max Mustermann-Testpatient (official) Male, DoB: 1970-01-01 ( Medical record number: SYMPTOM-PAT-1 (use: usual))](Patient-mii-exa-symptom-patient-1.md)

**encounter**: [Encounter: identifier = Visit number: F_20261130_001; status = finished; class = ambulatory (ActCode#AMB); period = 2026-11-30 09:00:00+0100 --> 2026-11-30 10:30:00+0100](Encounter-mii-exa-symptom-encounter-2.md)

**onset**: 2026-09-01 --> 2026-09-30

**recordedDate**: 2026-11-30

### Evidences

| | |
| :--- | :--- |
| - | **Detail** |
| * | [Observation Symptom](Observation-mii-exa-symptom-chestpain.md) |

**note**: 

> 

Wiederkehrende Beschwerden seit September, Abklärung läuft.




## Resource Content

```json
{
  "resourceType" : "Condition",
  "id" : "mii-exa-symptom-chestpain-condition",
  "meta" : {
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/condition-assertedDate",
    "valueDateTime" : "2026-11-30"
  }],
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:b3341aca-355f-4134-a0e6-639da06b908f"
  }],
  "clinicalStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
      "code" : "active",
      "display" : "Active"
    }]
  },
  "verificationStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
      "code" : "confirmed",
      "display" : "Confirmed"
    }]
  },
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
      "code" : "problem-list-item",
      "display" : "Problem List Item"
    }]
  }],
  "severity" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "6736007",
      "display" : "Moderate severity"
    }]
  },
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "29857009",
      "display" : "Chest pain"
    }]
  },
  "bodySite" : [{
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "51185008",
      "display" : "Thoracic structure"
    }]
  }],
  "subject" : {
    "reference" : "Patient/mii-exa-symptom-patient-1"
  },
  "encounter" : {
    "reference" : "Encounter/mii-exa-symptom-encounter-2"
  },
  "onsetPeriod" : {
    "start" : "2026-09-01",
    "end" : "2026-09-30"
  },
  "recordedDate" : "2026-11-30",
  "evidence" : [{
    "detail" : [{
      "reference" : "Observation/mii-exa-symptom-chestpain"
    }]
  }],
  "note" : [{
    "text" : "Wiederkehrende Beschwerden seit September, Abklärung läuft."
  }]
}

```
