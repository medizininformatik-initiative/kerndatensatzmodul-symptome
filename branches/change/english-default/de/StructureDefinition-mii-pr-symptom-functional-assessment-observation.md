# MII PR Symptom Functional Assessment Observation - MII IG Symptom v2027.0.0

## Ressourcenprofil: MII PR Symptom Functional Assessment Observation 

Dieses Profil enthält ein einzelnes Ergebnis eines Assessments der Funktionsfähigkeit, z. B. ein Item oder einen Gesamtwert.

Hinweise und Beispiele: [Anleitung für Implementierende](implementer-guidance.md).

**Usages:**

* Refer to this Profil: [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.md)
* Examples for this Profil: [Observation/mii-exa-symptom-barthel-index-bathing](Observation-mii-exa-symptom-barthel-index-bathing.md), [Observation/mii-exa-symptom-barthel-index-bladder](Observation-mii-exa-symptom-barthel-index-bladder.md), [Observation/mii-exa-symptom-barthel-index-bowel](Observation-mii-exa-symptom-barthel-index-bowel.md), [Observation/mii-exa-symptom-barthel-index-dressing](Observation-mii-exa-symptom-barthel-index-dressing.md)... Show 8 more, [Observation/mii-exa-symptom-barthel-index-feeding](Observation-mii-exa-symptom-barthel-index-feeding.md), [Observation/mii-exa-symptom-barthel-index-grooming](Observation-mii-exa-symptom-barthel-index-grooming.md), [Observation/mii-exa-symptom-barthel-index-mobility](Observation-mii-exa-symptom-barthel-index-mobility.md), [Observation/mii-exa-symptom-barthel-index-stairs](Observation-mii-exa-symptom-barthel-index-stairs.md), [Observation/mii-exa-symptom-barthel-index-toileting](Observation-mii-exa-symptom-barthel-index-toileting.md), [Observation/mii-exa-symptom-barthel-index-total](Observation-mii-exa-symptom-barthel-index-total.md), [Observation/mii-exa-symptom-barthel-index-transfer](Observation-mii-exa-symptom-barthel-index-transfer.md) and [Observation/mii-exa-symptom-whodas-total](Observation-mii-exa-symptom-whodas-total.md)
* CapabilityStatements using this Profil: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/de.medizininformatikinitiative.kerndatensatz.symptom|current/StructureDefinition/StructureDefinition-mii-pr-symptom-functional-assessment-observation.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [FunctionalAssessmentObservation](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentObservation.html) 

#### Constraints

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [FunctionalAssessmentObservation](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentObservation.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [FunctionalAssessmentObservation](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentObservation.html) 

#### Constraints

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [FunctionalAssessmentObservation](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentObservation.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-mii-pr-symptom-functional-assessment-observation.csv), [Excel](../StructureDefinition-mii-pr-symptom-functional-assessment-observation.xlsx), [Schematron](../StructureDefinition-mii-pr-symptom-functional-assessment-observation.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mii-pr-symptom-functional-assessment-observation",
  "url" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation",
  "version" : "2027.0.0",
  "name" : "MII_PR_Symptom_Functional_Assessment_Observation",
  "title" : "MII PR Symptom Functional Assessment Observation",
  "status" : "active",
  "date" : "2026-12-17T17:03:40+00:00",
  "publisher" : "Medizininformatik Initiative",
  "contact" : [{
    "name" : "Medizininformatik Initiative",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.medizininformatik-initiative.de/"
    }]
  }],
  "description" : "Einzelnes Ergebnis eines Assessments der Funktionsfähigkeit, z. B. ein Item oder ein Gesamtwert. Abgeleitet von der Functional Assessment Observation des HL7 Symptoms IG.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "en-US"
      },
      {
        "url" : "content",
        "valueString" : "Single result of a functional assessment, e.g. an item or a total score. Derived from the Functional Assessment Observation of the HL7 Symptoms IG."
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "sct-concept",
    "uri" : "http://snomed.info/conceptdomain",
    "name" : "SNOMED CT Concept Domain Binding"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "sct-attr",
    "uri" : "http://snomed.org/attributebinding",
    "name" : "SNOMED CT Attribute Binding"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Observation",
  "baseDefinition" : "http://hl7.org/fhir/uv/symptoms/StructureDefinition/FunctionalAssessmentObservation",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Observation",
      "path" : "Observation",
      "constraint" : [{
        "key" : "mii-fa-1",
        "severity" : "warning",
        "human" : "Es SOLL mindestens eine ICF-Kategorie mit Angabe der ICF-Version angegeben werden.",
        "expression" : "category.coding.where(system = 'http://hl7.org/fhir/sid/icf' and version.exists()).exists()",
        "source" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
      },
      {
        "key" : "mii-fa-2",
        "severity" : "error",
        "human" : "Jede ICF-Kodierung in category MUSS die ICF-Version angeben.",
        "expression" : "category.coding.where(system = 'http://hl7.org/fhir/sid/icf').all(version.exists())",
        "source" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
      }]
    },
    {
      "id" : "Observation.category:functionalDomain",
      "path" : "Observation.category",
      "sliceName" : "functionalDomain",
      "short" : "ICF-Kategorien, auf die sich das Assessment bezieht"
    },
    {
      "id" : "Observation.code",
      "path" : "Observation.code",
      "short" : "Item oder Gesamtwert des Instruments"
    },
    {
      "id" : "Observation.performer",
      "path" : "Observation.performer",
      "comment" : "Wird performer aus Datenschutzgründen nicht übermittelt, enthält das Element nur die Extension data-absent-reason mit dem Wert masked."
    }]
  }
}

```
