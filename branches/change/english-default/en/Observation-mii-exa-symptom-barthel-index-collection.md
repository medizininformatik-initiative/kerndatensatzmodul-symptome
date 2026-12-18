# Beispiel Funktionsassessment (Barthel-Index, Gruppierung) - MII IG Symptom v2027.0.0

## Example Observation: Beispiel Funktionsassessment (Barthel-Index, Gruppierung)

-------

**English**

-------

Profile: [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.md)

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**status**: Final

**category**: Survey, b, d

**code**: Barthel index panel

**subject**: [Max Mustermann-Testpatient (official) Male, DoB: 1970-01-01 ( Medical record number: SYMPTOM-PAT-1 (use: usual))](Patient-mii-exa-symptom-patient-1.md)

**encounter**: [Encounter: identifier = Visit number: F_20260310_001; status = finished; class = ambulatory (ActCode#AMB); period = 2026-03-10 09:30:00+0100 --> 2026-03-10 11:00:00+0100](Encounter-mii-exa-symptom-encounter-1.md)

**effective**: 2026-03-10 10:00:00+0100

**performer**: ?rref?

**hasMember**: 

* [Observation Total score Barthel Index](Observation-mii-exa-symptom-barthel-index-total.md)
* [Observation Feeding or eating - functional ability](Observation-mii-exa-symptom-barthel-index-feeding.md)
* [Observation Transferring - functional ability](Observation-mii-exa-symptom-barthel-index-transfer.md)
* [Observation Grooming - functional ability](Observation-mii-exa-symptom-barthel-index-grooming.md)
* [Observation Toileting - functional ability](Observation-mii-exa-symptom-barthel-index-toileting.md)
* [Observation Bathing - functional ability](Observation-mii-exa-symptom-barthel-index-bathing.md)
* [Observation Ambulation - functional ability](Observation-mii-exa-symptom-barthel-index-mobility.md)
* [Observation Stairs - functional ability](Observation-mii-exa-symptom-barthel-index-stairs.md)
* [Observation Dressing - functional ability](Observation-mii-exa-symptom-barthel-index-dressing.md)
* [Observation Bowel control - functional ability](Observation-mii-exa-symptom-barthel-index-bowel.md)
* [Observation Bladder control - functional ability](Observation-mii-exa-symptom-barthel-index-bladder.md)



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-symptom-barthel-index-collection",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-collection"],
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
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
      "code" : "b"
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
      "system" : "http://loinc.org",
      "code" : "96762-0",
      "display" : "Barthel index panel"
    }]
  },
  "subject" : {
    "reference" : "Patient/mii-exa-symptom-patient-1"
  },
  "encounter" : {
    "reference" : "Encounter/mii-exa-symptom-encounter-1"
  },
  "effectiveDateTime" : "2026-03-10T10:00:00+01:00",
  "performer" : [{
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason",
      "valueCode" : "masked"
    }]
  }],
  "hasMember" : [{
    "reference" : "Observation/mii-exa-symptom-barthel-index-total"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-feeding"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-transfer"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-grooming"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-toileting"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-bathing"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-mobility"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-stairs"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-dressing"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-bowel"
  },
  {
    "reference" : "Observation/mii-exa-symptom-barthel-index-bladder"
  }]
}

```
