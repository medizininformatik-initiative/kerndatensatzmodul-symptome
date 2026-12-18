# Beispiel Funktionsassessment (WHODAS 2.0, Gruppierung) - MII IG Symptom v2027.0.0

## Example Observation: Beispiel Funktionsassessment (WHODAS 2.0, Gruppierung)

-------

**English**

-------

Profile: [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.md)

**status**: Final

**category**: Survey, d

**code**: WHODAS (World Health Organization Disability Assessment Schedule) 2.0 12-item short version

**subject**: [Max Mustermann-Testpatient (no stated gender), DoB: 1970-01-01](Patient-mii-exa-symptom-patient-1.md)

**effective**: 2026-03-10 10:00:00+0100

**performer**: ?rref?

**hasMember**: [Observation WHODAS (World Health Organization Disability Assessment Schedule) 2.0 12-item short version score](Observation-mii-exa-symptom-whodas-total.md)



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-symptom-whodas-collection",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-collection"]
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
      "code" : "d"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "1354559009",
      "display" : "WHODAS (World Health Organization Disability Assessment Schedule) 2.0 12-item short version"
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
  "hasMember" : [{
    "reference" : "Observation/mii-exa-symptom-whodas-total"
  }]
}

```
