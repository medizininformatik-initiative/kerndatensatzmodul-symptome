# MII PR Symptom Functional Assessment Collection - MII IG Symptom v2027.0.0

## Ressourcenprofil: MII PR Symptom Functional Assessment Collection 

Dieses Profil gruppiert die Ergebnisse eines Assessments der Funktionsfähigkeit über `hasMember`.

Hinweise und Beispiele: [Anleitung für Implementierende](implementer-guidance.md).

**Usages:**

* Examples for this Profil: [Observation/mii-exa-symptom-barthel-index-collection](Observation-mii-exa-symptom-barthel-index-collection.md) and [Observation/mii-exa-symptom-whodas-collection](Observation-mii-exa-symptom-whodas-collection.md)
* CapabilityStatements using this Profil: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/de.medizininformatikinitiative.kerndatensatz.symptom|current/StructureDefinition/StructureDefinition-mii-pr-symptom-functional-assessment-collection.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [FunctionalAssessmentCollection](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentCollection.html) 

#### Constraints

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [FunctionalAssessmentCollection](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentCollection.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [FunctionalAssessmentCollection](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentCollection.html) 

#### Constraints

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [FunctionalAssessmentCollection](http://hl7.org/fhir/uv/symptoms/STU1/StructureDefinition-FunctionalAssessmentCollection.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-mii-pr-symptom-functional-assessment-collection.csv), [Excel](../StructureDefinition-mii-pr-symptom-functional-assessment-collection.xlsx), [Schematron](../StructureDefinition-mii-pr-symptom-functional-assessment-collection.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mii-pr-symptom-functional-assessment-collection",
  "url" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-collection",
  "version" : "2027.0.0",
  "name" : "MII_PR_Symptom_Functional_Assessment_Collection",
  "title" : "MII PR Symptom Functional Assessment Collection",
  "status" : "active",
  "date" : "2026-12-18T09:26:54+00:00",
  "publisher" : "Medizininformatik Initiative",
  "contact" : [{
    "name" : "Medizininformatik Initiative",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.medizininformatik-initiative.de/"
    }]
  }],
  "description" : "Gruppiert die Ergebnisse eines Assessments der Funktionsfähigkeit. Abgeleitet von der Functional Assessment Collection des HL7 Symptoms IG.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "en-US"
      },
      {
        "url" : "content",
        "valueString" : "Groups the results of a functional assessment. Derived from the Functional Assessment Collection of the HL7 Symptoms IG."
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
  "baseDefinition" : "http://hl7.org/fhir/uv/symptoms/StructureDefinition/FunctionalAssessmentCollection",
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
        "source" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-collection"
      },
      {
        "key" : "mii-fa-2",
        "severity" : "error",
        "human" : "Jede ICF-Kodierung in category MUSS die ICF-Version angeben.",
        "expression" : "category.coding.where(system = 'http://hl7.org/fhir/sid/icf').all(version.exists())",
        "source" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-collection"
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
      "short" : "Verwendetes Instrument"
    },
    {
      "id" : "Observation.performer",
      "path" : "Observation.performer",
      "comment" : "Wird performer aus Datenschutzgründen nicht übermittelt, enthält das Element nur die Extension data-absent-reason mit dem Wert masked."
    },
    {
      "id" : "Observation.hasMember",
      "path" : "Observation.hasMember",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"]
      }]
    }]
  }
}

```
