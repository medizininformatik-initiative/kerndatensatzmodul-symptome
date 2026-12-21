# Beispiel Phänotyp-Observation (Trichterbrust, abwesend) - MII IG Symptom v2027.0.0

## Example Observation: Beispiel Phänotyp-Observation (Trichterbrust, abwesend)

-------

**English**

-------

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**identifier**: [Uniform Resource Identifier (URI)](http://terminology.hl7.org/7.0.1/NamingSystem-uri.html)/urn:uuid:ea3669a7-8c18-4c81-a460-1c843c75a232

**status**: Final

**category**: Exam

**code**: Pectus excavatum

**subject**: [Max Mustermann-Testpatient (official) Male, DoB: 1970-01-01 ( Medical record number: SYMPTOM-PAT-1 (use: usual))](Patient-mii-exa-symptom-patient-1.md)

**encounter**: [Encounter: identifier = Visit number: F_20261130_001; status = finished; class = ambulatory (ActCode#AMB); period = 2026-11-30 09:00:00+0100 --> 2026-11-30 10:30:00+0100](Encounter-mii-exa-symptom-encounter-2.md)

**effective**: 2026-11-30

**performer**: ?rref?

**value**: Absent



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "mii-exa-symptom-pectus-excavatum-absent",
  "meta" : {
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:ea3669a7-8c18-4c81-a460-1c843c75a232"
  }],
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
      "code" : "HP:0000767",
      "display" : "Pectus excavatum"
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
      "system" : "http://loinc.org",
      "code" : "LA9634-2",
      "display" : "Absent"
    }]
  }
}

```
