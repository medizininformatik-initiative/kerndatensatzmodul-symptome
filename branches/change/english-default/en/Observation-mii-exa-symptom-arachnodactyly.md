# Beispiel Phänotyp-Observation (Arachnodaktylie) - MII IG Symptom v2027.0.0

## Example Observation: Beispiel Phänotyp-Observation (Arachnodaktylie)

-------

**English**

-------

**status**: Final

**category**: Exam

**code**: Arachnodactyly

**subject**: [Max Mustermann-Testpatient (no stated gender), DoB: 1970-01-01](Patient-mii-exa-symptom-patient-1.md)

**effective**: 2026-11-30

**performer**: ?rref?

**value**: Present



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-symptom-arachnodactyly",
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "exam",
      "display" : "Exam"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://human-phenotype-ontology.org",
      "code" : "HP:0001166",
      "display" : "Arachnodactyly"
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
      "system" : "http://loinc.org",
      "code" : "LA9633-4",
      "display" : "Present"
    }]
  }
}

```
