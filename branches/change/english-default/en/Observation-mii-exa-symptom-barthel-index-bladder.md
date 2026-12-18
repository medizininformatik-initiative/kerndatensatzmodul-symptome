# Beispiel Funktionsassessment (Barthel-Index, Harnkontinenz) - MII IG Symptom v2027.0.0

## Example Observation: Beispiel Funktionsassessment (Barthel-Index, Harnkontinenz)

-------

**English**

-------

Profile: [MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.md)

**status**: Final

**category**: Survey, b620

**code**: Bladder control - functional ability

**subject**: [Max Mustermann-Testpatient (no stated gender), DoB: 1970-01-01](Patient-mii-exa-symptom-patient-1.md)

**effective**: 2026-03-10 10:00:00+0100

**performer**: ?rref?

**value**: 10 Punktwert (Details: UCUM code1 = '1')



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-symptom-barthel-index-bladder",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"]
  },
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "survey"
    }]
  },
  {
    "coding" : [{
      "system" : "http://hl7.org/fhir/sid/icf",
      "version" : "2005",
      "code" : "b620"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "96760-4",
      "display" : "Bladder control - functional ability"
    }]
  },
  "subject" : {
    "reference" : "Patient/mii-exa-symptom-patient-1"
  },
  "effectiveDateTime" : "2026-03-10T10:00:00+01:00",
  "performer" : [{
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason",
      "valueCode" : "masked"
    }]
  }],
  "valueQuantity" : {
    "value" : 10,
    "unit" : "Punktwert",
    "system" : "http://unitsofmeasure.org",
    "code" : "1"
  }
}

```
