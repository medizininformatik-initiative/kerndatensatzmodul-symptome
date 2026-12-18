# Beispiel Condition (Vitreoretinochoroidopathie) - MII IG Symptom v2027.0.0

## Example Condition: Beispiel Condition (Vitreoretinochoroidopathie)

-------

**English**

-------

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**Condition Asserted Date**: 2023-10-30

**identifier**: [Uniform Resource Identifier (URI)](http://terminology.hl7.org/7.5.0/NamingSystem-uri.html)/urn:uuid:aa4d7f0c-4335-4348-8058-e2a42ab99bb8

**clinicalStatus**: Active

**verificationStatus**: Confirmed

**category**: Problem List Item

**code**: Autosomal dominant vitreoretinochoroidopathy

**subject**: [Erika Musterfrau-Testpatientin (official) Female, DoB: 1970-01-01 ( Medical record number: SYMPTOM-PAT-2 (use: usual))](Patient-mii-exa-symptom-patient-2.md)

**encounter**: [Encounter: identifier = Visit number: F_20231030_001; status = finished; class = ambulatory (ActCode#AMB); period = 2023-10-30 10:00:00+0100 --> 2023-10-30 11:00:00+0100](Encounter-mii-exa-symptom-encounter-3.md)

**onset**: ?-?

**recordedDate**: 2023-10-30



## Resource Content

```json
{
  "resourceType" : "Condition",
  "id" : "mii-exa-symptom-vitreoretinochoroidopathy",
  "meta" : {
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/condition-assertedDate",
    "valueDateTime" : "2023-10-30"
  }],
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:aa4d7f0c-4335-4348-8058-e2a42ab99bb8"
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
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "711162004",
      "display" : "Autosomal dominant vitreoretinochoroidopathy"
    }]
  },
  "subject" : {
    "reference" : "Patient/mii-exa-symptom-patient-2"
  },
  "encounter" : {
    "reference" : "Encounter/mii-exa-symptom-encounter-3"
  },
  "onsetRange" : {
    "extension" : [{
      "url" : "http://fhir.de/StructureDefinition/lebensphase",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "255398004",
          "display" : "Childhood"
        }]
      }
    }]
  },
  "recordedDate" : "2023-10-30"
}

```
