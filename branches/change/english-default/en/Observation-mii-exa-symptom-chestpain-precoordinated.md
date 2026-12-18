# Beispiel Symptom-Observation (Brustschmerz, präkoordiniert) - MII IG Symptom v2027.0.0

## Example Observation: Beispiel Symptom-Observation (Brustschmerz, präkoordiniert)

-------

**English**

-------

Profile: [Symptom Observation](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-SymptomObservation.html)

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**identifier**: [Uniform Resource Identifier (URI)](http://terminology.hl7.org/7.1.0/NamingSystem-uri.html)/urn:uuid:650e3a25-7471-40bf-a1e7-c027924dc9c9

**status**: Final

**category**: Symptom

**code**: Symptom

**subject**: [Max Mustermann-Testpatient (official) Male, DoB: 1970-01-01 ( Medical record number: SYMPTOM-PAT-1 (use: usual))](Patient-mii-exa-symptom-patient-1.md)

**encounter**: [Encounter: identifier = Visit number: F_20261130_001; status = finished; class = ambulatory (ActCode#AMB); period = 2026-11-30 09:00:00+0100 --> 2026-11-30 10:30:00+0100](Encounter-mii-exa-symptom-encounter-2.md)

**effective**: 2026-11-30

**performer**: ?rref?

**value**: Chest pain

### Components

| | | |
| :--- | :--- | :--- |
| - | **Code** | **Value[x]** |
| * | Severity of symptoms | Moderate severity |



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-symptom-chestpain-precoordinated",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/uv/symptoms/StructureDefinition/SymptomObservation"],
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:650e3a25-7471-40bf-a1e7-c027924dc9c9"
  }],
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://hl7.org/fhir/uv/symptoms/CodeSystem/SymptomTemporary",
      "code" : "symptom",
      "display" : "Symptom"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "75325-1",
      "display" : "Symptom"
    }]
  },
  "subject" : {
    "reference" : "Patient/mii-exa-symptom-patient-1"
  },
  "encounter" : {
    "reference" : "Encounter/mii-exa-symptom-encounter-2"
  },
  "effectiveDateTime" : "2026-11-30",
  "performer" : [{
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason",
      "valueCode" : "masked"
    }]
  }],
  "valueCodeableConcept" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "29857009",
      "display" : "Chest pain"
    }]
  },
  "component" : [{
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "64750-3",
        "display" : "Severity of symptoms"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "6736007",
        "display" : "Moderate severity"
      }]
    }
  }]
}

```
