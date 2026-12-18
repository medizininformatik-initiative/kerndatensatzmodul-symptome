# Beispiel Condition (Vitreoretinochoroidopathie) - MII IG Symptom v2027.0.0

## Example Condition: Beispiel Condition (Vitreoretinochoroidopathie)

-------

**English**

-------

**Condition Asserted Date**: 2023-10-30

**clinicalStatus**: Active

**verificationStatus**: Confirmed

**code**: Autosomal dominant vitreoretinochoroidopathy

**subject**: [Erika Musterfrau-Testpatientin (no stated gender), DoB: 1970-01-01](Patient-mii-exa-symptom-patient-2.md)

**recordedDate**: 2023-10-30



## Resource Content

```json
{
  "resourceType" : "Condition",
  "id" : "mii-exa-symptom-vitreoretinochoroidopathy",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/condition-assertedDate",
    "valueDateTime" : "2023-10-30"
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
  "recordedDate" : "2023-10-30"
}

```
