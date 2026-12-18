# Beispiel Symptom-Observation (Brustschmerz, präkoordiniert) - MII IG Symptom v2027.0.0

## Example Observation: Beispiel Symptom-Observation (Brustschmerz, präkoordiniert)

-------

**English**

-------

Profile: [Symptom Observation](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-SymptomObservation.html)

**status**: Final

**category**: Symptom

**code**: Symptom

**subject**: [Max Mustermann-Testpatient (no stated gender), DoB: 1970-01-01](Patient-mii-exa-symptom-patient-1.md)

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
    "profile" : ["http://hl7.org/fhir/uv/symptoms/StructureDefinition/SymptomObservation"]
  },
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
