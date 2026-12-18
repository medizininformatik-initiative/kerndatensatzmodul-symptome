# MII ImplementationGuide Ressource - MII IG Symptom v2027.0.0

## MII ImplementationGuide Ressource

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

Diese ImplementationGuide-Ressource definiert die technischen Details dieser Publikation, einschließlich Abhängigkeiten und Veröffentlichungsparametern.

* [XML](../ImplementationGuide-mii-ig-symptom.xml)
* [JSON](../ImplementationGuide-mii-ig-symptom.json)

### Versionsübergreifende Analyse

This is an R4 IG. None of the features it uses are changed in R4B, so it can be used as is with R4B systems. Packages for both [R4 (de.medizininformatikinitiative.kerndatensatz.symptom.r4)](../package.r4.tgz) and [R4B (de.medizininformatikinitiative.kerndatensatz.symptom.r4b)](../package.r4b.tgz) are available.

### IG-Abhängigkeiten

Dieser IG enthält die folgenden Abhängigkeiten von anderen IGs.










> **Woher die Versionen kommen.** Jedes Paket der Tabelle ist direkt in [`sushi-config.yaml`](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/blob/master/sushi-config.yaml) (`dependencies:`) gepinnt — auch `hl7.terminology.r4` (THO) und `hl7.fhir.uv.extensions.r4`, und diese beiden mit Bedacht: Die [Automatik des IG Publishers](https://build.fhir.org/ig/FHIR/ig-guidance/versions.html#automatic-packages) liest ausschließlich die **eigene** Abhängigkeitsliste dieses Leitfadens; ohne direkten Pin würde jeder Build stillschweigend das jeweils aktuellste THO-/Extensions-Release injizieren — eine allein im MII-Meta-Paket gepinnte Version kann den Build nicht steuern (verifiziert im Publisher-Quellcode des gepinnten Release). Eine wöchentliche Prüfung warnt, wenn diese beiden Pins von den Vorgaben des gepinnten Meta-Pakets abweichen; die von einem konkreten Build verwendeten Versionen stehen in dessen `qa-versions.json`.

### Globale Profile

Dieser IG deklariert die folgenden globalen Profile — Profile, die für jede unter diesem Leitfaden ausgetauschte Instanz ihres Ressourcentyps gelten. Eine leere Tabelle bedeutet: Dieses Modul deklariert keine.

*There are no Global profiles defined*

### Urheberrechte

This publication includes IP covered under the following statements.

* This material contains content from [LOINC](http://loinc.org). LOINC is copyright © 1995-2020, Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the [license](http://loinc.org/license). LOINC® is a registered United States trademark of Regenstrief Institute, Inc.

* LOINC: [Observation/mii-exa-symptom-arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.md), [Observation/mii-exa-symptom-barthel-index-bathing](Observation-mii-exa-symptom-barthel-index-bathing.md)... Show 15 more, [Observation/mii-exa-symptom-barthel-index-bladder](Observation-mii-exa-symptom-barthel-index-bladder.md), [Observation/mii-exa-symptom-barthel-index-bowel](Observation-mii-exa-symptom-barthel-index-bowel.md), [Observation/mii-exa-symptom-barthel-index-collection](Observation-mii-exa-symptom-barthel-index-collection.md), [Observation/mii-exa-symptom-barthel-index-dressing](Observation-mii-exa-symptom-barthel-index-dressing.md), [Observation/mii-exa-symptom-barthel-index-feeding](Observation-mii-exa-symptom-barthel-index-feeding.md), [Observation/mii-exa-symptom-barthel-index-grooming](Observation-mii-exa-symptom-barthel-index-grooming.md), [Observation/mii-exa-symptom-barthel-index-mobility](Observation-mii-exa-symptom-barthel-index-mobility.md), [Observation/mii-exa-symptom-barthel-index-stairs](Observation-mii-exa-symptom-barthel-index-stairs.md), [Observation/mii-exa-symptom-barthel-index-toileting](Observation-mii-exa-symptom-barthel-index-toileting.md), [Observation/mii-exa-symptom-barthel-index-total](Observation-mii-exa-symptom-barthel-index-total.md), [Observation/mii-exa-symptom-barthel-index-transfer](Observation-mii-exa-symptom-barthel-index-transfer.md), [Observation/mii-exa-symptom-blood-pressure](Observation-mii-exa-symptom-blood-pressure.md), [Observation/mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.md), [Observation/mii-exa-symptom-chestpain-precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.md) and [Observation/mii-exa-symptom-pectus-excavatum-absent](Observation-mii-exa-symptom-pectus-excavatum-absent.md)


* This material contains content that is copyright of SNOMED International. Implementers of these specifications must have the appropriate SNOMED CT Affiliate license - for more information contact [https://www.snomed.org/get-snomed](https://www.snomed.org/get-snomed) or [info@snomed.org](mailto:info@snomed.org).

* [SNOMED Clinical Terms&reg; (SNOMED CT&reg;)](http://hl7.org/fhir/R4/codesystem-snomedct.html): [Condition/mii-exa-symptom-chestpain-condition](Condition-mii-exa-symptom-chestpain-condition.md), [Condition/mii-exa-symptom-vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.md)... Show 7 more, [MII_PR_Symptom_Condition](StructureDefinition-mii-pr-symptom-condition.md), [MII_PR_Symptom_Observation](StructureDefinition-mii-pr-symptom-observation.md), [Observation/mii-exa-symptom-barthel-index-total](Observation-mii-exa-symptom-barthel-index-total.md), [Observation/mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.md), [Observation/mii-exa-symptom-chestpain-precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.md), [Observation/mii-exa-symptom-whodas-collection](Observation-mii-exa-symptom-whodas-collection.md) and [Observation/mii-exa-symptom-whodas-total](Observation-mii-exa-symptom-whodas-total.md)


* This material derives from the HL7 Terminology (THO). THO is copyright ©1989+ Health Level Seven International and is made available under the CC0 designation. For more licensing information see: [https://terminology.hl7.org/license.html](https://terminology.hl7.org/license.html)

* [Condition Category Codes](http://terminology.hl7.org/7.5.0/CodeSystem-condition-category.html): [Condition/mii-exa-symptom-chestpain-condition](Condition-mii-exa-symptom-chestpain-condition.md) and [Condition/mii-exa-symptom-vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.md)
* [Condition Clinical Status Codes](http://terminology.hl7.org/7.5.0/CodeSystem-condition-clinical.html): [Condition/mii-exa-symptom-chestpain-condition](Condition-mii-exa-symptom-chestpain-condition.md) and [Condition/mii-exa-symptom-vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.md)
* [ConditionVerificationStatus](http://terminology.hl7.org/7.5.0/CodeSystem-condition-ver-status.html): [Condition/mii-exa-symptom-chestpain-condition](Condition-mii-exa-symptom-chestpain-condition.md) and [Condition/mii-exa-symptom-vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.md)
* [Observation Category Codes](http://terminology.hl7.org/7.5.0/CodeSystem-observation-category.html): [MII_PR_Symptom_Functional_Assessment_Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.md), [MII_PR_Symptom_Functional_Assessment_Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.md)... Show 17 more, [Observation/mii-exa-symptom-arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.md), [Observation/mii-exa-symptom-barthel-index-bathing](Observation-mii-exa-symptom-barthel-index-bathing.md), [Observation/mii-exa-symptom-barthel-index-bladder](Observation-mii-exa-symptom-barthel-index-bladder.md), [Observation/mii-exa-symptom-barthel-index-bowel](Observation-mii-exa-symptom-barthel-index-bowel.md), [Observation/mii-exa-symptom-barthel-index-collection](Observation-mii-exa-symptom-barthel-index-collection.md), [Observation/mii-exa-symptom-barthel-index-dressing](Observation-mii-exa-symptom-barthel-index-dressing.md), [Observation/mii-exa-symptom-barthel-index-feeding](Observation-mii-exa-symptom-barthel-index-feeding.md), [Observation/mii-exa-symptom-barthel-index-grooming](Observation-mii-exa-symptom-barthel-index-grooming.md), [Observation/mii-exa-symptom-barthel-index-mobility](Observation-mii-exa-symptom-barthel-index-mobility.md), [Observation/mii-exa-symptom-barthel-index-stairs](Observation-mii-exa-symptom-barthel-index-stairs.md), [Observation/mii-exa-symptom-barthel-index-toileting](Observation-mii-exa-symptom-barthel-index-toileting.md), [Observation/mii-exa-symptom-barthel-index-total](Observation-mii-exa-symptom-barthel-index-total.md), [Observation/mii-exa-symptom-barthel-index-transfer](Observation-mii-exa-symptom-barthel-index-transfer.md), [Observation/mii-exa-symptom-blood-pressure](Observation-mii-exa-symptom-blood-pressure.md), [Observation/mii-exa-symptom-pectus-excavatum-absent](Observation-mii-exa-symptom-pectus-excavatum-absent.md), [Observation/mii-exa-symptom-whodas-collection](Observation-mii-exa-symptom-whodas-collection.md) and [Observation/mii-exa-symptom-whodas-total](Observation-mii-exa-symptom-whodas-total.md)
* [identifierType](http://terminology.hl7.org/7.5.0/CodeSystem-v2-0203.html): [Encounter/mii-exa-symptom-encounter-1](Encounter-mii-exa-symptom-encounter-1.md), [Encounter/mii-exa-symptom-encounter-2](Encounter-mii-exa-symptom-encounter-2.md), [Encounter/mii-exa-symptom-encounter-3](Encounter-mii-exa-symptom-encounter-3.md), [Patient/mii-exa-symptom-patient-1](Patient-mii-exa-symptom-patient-1.md) and [Patient/mii-exa-symptom-patient-2](Patient-mii-exa-symptom-patient-2.md)
* [ActCode](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html): [Encounter/mii-exa-symptom-encounter-1](Encounter-mii-exa-symptom-encounter-1.md), [Encounter/mii-exa-symptom-encounter-2](Encounter-mii-exa-symptom-encounter-2.md) and [Encounter/mii-exa-symptom-encounter-3](Encounter-mii-exa-symptom-encounter-3.md)
* [ActReason](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html): [Condition/mii-exa-symptom-chestpain-condition](Condition-mii-exa-symptom-chestpain-condition.md), [Condition/mii-exa-symptom-vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.md)... Show 24 more, [Encounter/mii-exa-symptom-encounter-1](Encounter-mii-exa-symptom-encounter-1.md), [Encounter/mii-exa-symptom-encounter-2](Encounter-mii-exa-symptom-encounter-2.md), [Encounter/mii-exa-symptom-encounter-3](Encounter-mii-exa-symptom-encounter-3.md), [Observation/mii-exa-symptom-arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.md), [Observation/mii-exa-symptom-barthel-index-bathing](Observation-mii-exa-symptom-barthel-index-bathing.md), [Observation/mii-exa-symptom-barthel-index-bladder](Observation-mii-exa-symptom-barthel-index-bladder.md), [Observation/mii-exa-symptom-barthel-index-bowel](Observation-mii-exa-symptom-barthel-index-bowel.md), [Observation/mii-exa-symptom-barthel-index-collection](Observation-mii-exa-symptom-barthel-index-collection.md), [Observation/mii-exa-symptom-barthel-index-dressing](Observation-mii-exa-symptom-barthel-index-dressing.md), [Observation/mii-exa-symptom-barthel-index-feeding](Observation-mii-exa-symptom-barthel-index-feeding.md), [Observation/mii-exa-symptom-barthel-index-grooming](Observation-mii-exa-symptom-barthel-index-grooming.md), [Observation/mii-exa-symptom-barthel-index-mobility](Observation-mii-exa-symptom-barthel-index-mobility.md), [Observation/mii-exa-symptom-barthel-index-stairs](Observation-mii-exa-symptom-barthel-index-stairs.md), [Observation/mii-exa-symptom-barthel-index-toileting](Observation-mii-exa-symptom-barthel-index-toileting.md), [Observation/mii-exa-symptom-barthel-index-total](Observation-mii-exa-symptom-barthel-index-total.md), [Observation/mii-exa-symptom-barthel-index-transfer](Observation-mii-exa-symptom-barthel-index-transfer.md), [Observation/mii-exa-symptom-blood-pressure](Observation-mii-exa-symptom-blood-pressure.md), [Observation/mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.md), [Observation/mii-exa-symptom-chestpain-precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.md), [Observation/mii-exa-symptom-pectus-excavatum-absent](Observation-mii-exa-symptom-pectus-excavatum-absent.md), [Observation/mii-exa-symptom-whodas-collection](Observation-mii-exa-symptom-whodas-collection.md), [Observation/mii-exa-symptom-whodas-total](Observation-mii-exa-symptom-whodas-total.md), [Patient/mii-exa-symptom-patient-1](Patient-mii-exa-symptom-patient-1.md) and [Patient/mii-exa-symptom-patient-2](Patient-mii-exa-symptom-patient-2.md)


### IG-Parametereinstellungen und Expansionsparameter

Expansionsparameter sind Query-Parameter, die an eine `ValueSet`- `$expand`-Operation übergeben werden können, um zu steuern, wie das ValueSet expandiert wird — also wie die vollständige Liste der Codes aus der ValueSet-Definition erzeugt wird. Die für diesen IG verwendeten [IG-Parameter](https://hl7.org/fhir/tools/en/CodeSystem-ig-parameters.html) sind in [`sushi-config.yaml`](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/blob/master/sushi-config.yaml) (`parameters:`) deklariert. Die Expansionsparameter, einschließlich der verwendeten SNOMED-CT-Version, stehen in den [Manifest-Parametern](Parameters-mii-param-symptom-manifest.md).



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "mii-ig-symptom",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-shareableimplementationguide",
    "http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-publishableimplementationguide",
    "http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-implementationguide"]
  },
  "language" : "en",
  "extension" : [{
    "url" : "https://www.medizininformatik-initiative.de/fhir/modul-meta/StructureDefinition/mii-ex-meta-license-codeable",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://spdx.org/licenses/",
        "code" : "CC-BY-4.0",
        "display" : "Creative Commons Attribution 4.0 International License"
      }]
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-approvalDate",
    "valueDate" : "2026-12-08"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/cqf-knowledgeCapability",
    "valueCode" : "shareable"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/cqf-knowledgeCapability",
    "valueCode" : "publishable"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-versionPolicy",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/artifact-version-policy-codes",
        "code" : "package",
        "display" : "Package"
      }]
    }
  },
  {
    "extension" : [{
      "url" : "packageId",
      "valueId" : "de.medizininformatikinitiative.kerndatensatz.symptom"
    },
    {
      "url" : "version",
      "valueString" : "2027.0.0"
    },
    {
      "url" : "uri",
      "valueUri" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom"
    }],
    "url" : "http://hl7.org/fhir/StructureDefinition/package-source"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2027"
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-author",
    "valueContactDetail" : {
      "telecom" : [{
        "system" : "email",
        "value" : "info@medizininformatik-initiative.de"
      }]
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-editor",
    "valueContactDetail" : {
      "name" : "Taskforce Core Data Set"
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-reviewer",
    "valueContactDetail" : {
      "name" : "Interoperability Working Group",
      "telecom" : [{
        "system" : "url",
        "value" : "https://www.medizininformatik-initiative.de/en/collaboration/interoperability-working-group"
      }]
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-reviewer",
    "valueContactDetail" : {
      "name" : "National Steering Committee",
      "telecom" : [{
        "system" : "url",
        "value" : "https://www.medizininformatik-initiative.de/en/collaboration/national-steering-committee"
      }]
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-endorser",
    "valueContactDetail" : {
      "name" : "Interoperability Working Group",
      "telecom" : [{
        "system" : "url",
        "value" : "https://www.medizininformatik-initiative.de/en/collaboration/interoperability-working-group"
      }]
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-endorser",
    "valueContactDetail" : {
      "name" : "National Steering Committee",
      "telecom" : [{
        "system" : "url",
        "value" : "https://www.medizininformatik-initiative.de/en/collaboration/national-steering-committee"
      }]
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/cqf-expansionParameters",
    "valueReference" : {
      "reference" : "Parameters/mii-param-symptom-manifest"
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm",
    "valueCoding" : {
      "system" : "http://hl7.org/fhir/version-algorithm",
      "code" : "semver"
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-usage",
    "valueMarkdown" : "Use this ImplementationGuide resource as a computable definition of all the parts of the corresponding module of the Medical Informatics Initiative core data set."
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-purpose",
    "valueMarkdown" : "Provide the computable publication unit for the MII Core Dataset Symptom module, enabling implementers to discover, validate, version, and apply the specification consistently."
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-topic",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl",
        "code" : "C4876"
      }]
    }
  }],
  "url" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/ImplementationGuide/mii-ig-symptom",
  "version" : "2027.0.0",
  "name" : "MII_IG_Symptom",
  "title" : "MII IG Symptom",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-18",
  "publisher" : "Medizininformatik Initiative",
  "contact" : [{
    "name" : "Medizininformatik Initiative",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.medizininformatik-initiative.de/"
    }]
  }],
  "description" : "Medizininformatik Initiative - Modul Symptom",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "packageId" : "de.medizininformatikinitiative.kerndatensatz.symptom",
  "license" : "CC-BY-4.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "de_medizininformatikinitiative_kerndatensatz_meta",
    "uri" : "https://www.medizininformatik-initiative.de/fhir/modul-meta/ImplementationGuide/mii-ig-meta",
    "packageId" : "de.medizininformatikinitiative.kerndatensatz.meta",
    "version" : "2027.0.0"
  },
  {
    "id" : "de_basisprofil_r4",
    "uri" : "http://fhir.org/packages/de.basisprofil.r4/ImplementationGuide/de.basisprofil.r4",
    "packageId" : "de.basisprofil.r4",
    "version" : "1.6.0"
  },
  {
    "id" : "hl7_fhir_uv_crmi",
    "uri" : "http://hl7.org/fhir/uv/crmi/ImplementationGuide/hl7.fhir.uv.crmi",
    "packageId" : "hl7.fhir.uv.crmi",
    "version" : "3.0.0-ballot"
  },
  {
    "id" : "hl7_terminology_r4",
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "7.5.0"
  },
  {
    "id" : "hl7_fhir_uv_extensions_r4",
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.4.1"
  },
  {
    "id" : "hl7_fhir_uv_symptoms",
    "uri" : "http://hl7.org/fhir/uv/symptoms/ImplementationGuide/hl7.fhir.uv.symptoms",
    "packageId" : "hl7.fhir.uv.symptoms",
    "version" : "1.0.0"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/expansion-parameters",
      "valueReference" : {
        "reference" : "Parameters/expansion-parameters"
      }
    },
    {
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.3.1"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2022+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "Release"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "i18n-default-lang"
      },
      {
        "url" : "value",
        "valueString" : "en"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "i18n-lang"
      },
      {
        "url" : "value",
        "valueString" : "de"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "translation-sources"
      },
      {
        "url" : "value",
        "valueString" : "input/translations/de"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludexml"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludejson"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludettl"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludemap"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "logging"
      },
      {
        "url" : "value",
        "valueString" : "init"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "logging"
      },
      {
        "url" : "value",
        "valueString" : "progress"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "logging"
      },
      {
        "url" : "value",
        "valueString" : "context"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "logging"
      },
      {
        "url" : "value",
        "valueString" : "html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "logging"
      },
      {
        "url" : "value",
        "valueString" : "tx"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "pin-canonicals"
      },
      {
        "url" : "value",
        "valueString" : "pin-all"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-expansion-params"
      },
      {
        "url" : "value",
        "valueString" : "../../input/resources/Parameters-expansion-manifest.json"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "pin-manifest"
      },
      {
        "url" : "value",
        "valueString" : "mii-param-symptom-manifest"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "suppress-mappings"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/v3"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "suppress-mappings"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/v3/cda"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/finding-observation"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/finding-condition"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/CapabilityStatement/metadata"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "input/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "template/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "wantGen-ttl"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "wantGen-ttl-html"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-mii-exa-symptom-vitreoretinochoroidopathy.html"
      }],
      "reference" : {
        "reference" : "Condition/mii-exa-symptom-vitreoretinochoroidopathy"
      },
      "name" : "Beispiel Condition (Vitreoretinochoroidopathie)",
      "description" : "Condition Autosomal-dominante Vitreoretinochoroidopathie. Der genaue Beginn ist unbekannt, daher ist die Lebensphase des Beginns angegeben.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-mii-exa-symptom-chestpain-condition.html"
      }],
      "reference" : {
        "reference" : "Condition/mii-exa-symptom-chestpain-condition"
      },
      "name" : "Beispiel Condition (wiederkehrender Brustschmerz)",
      "description" : "Wiederkehrender Brustschmerz, der längerfristig beobachtet wird und für den noch keine Diagnose gestellt ist. evidence.detail verweist auf die zugrundeliegende Observation.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-dressing.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-dressing"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, An- und Auskleiden)",
      "description" : "Einzelfunktion An- und Auskleiden eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-transfer.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-transfer"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Aufsetzen und Umsetzen)",
      "description" : "Einzelfunktion Aufsetzen und Umsetzen eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-mobility.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-mobility"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Aufstehen und Gehen)",
      "description" : "Einzelfunktion Aufstehen und Gehen eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-bathing.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-bathing"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Baden und Duschen)",
      "description" : "Einzelfunktion Baden und Duschen eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-feeding.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-feeding"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Essen)",
      "description" : "Einzelfunktion Essen eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-total.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-total"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Gesamtwert)",
      "description" : "Gesamtwert eines Barthel-Index (Summe der zehn Einzelfunktionen) nach dem Muster der Functional Assessment Observation des HL7 Symptoms IG.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-collection.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-collection"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Gruppierung)",
      "description" : "Gruppiert Gesamtwert und Einzelfunktionen eines Barthel-Index nach dem Muster der Functional Assessment Collection des HL7 Symptoms IG.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-collection"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-bladder.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-bladder"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Harnkontinenz)",
      "description" : "Einzelfunktion Harnkontinenz eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-grooming.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-grooming"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Sich waschen)",
      "description" : "Einzelfunktion Sich waschen eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-bowel.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-bowel"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Stuhlkontinenz)",
      "description" : "Einzelfunktion Stuhlkontinenz eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-toileting.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-toileting"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Toilettenbenutzung)",
      "description" : "Einzelfunktion Toilettenbenutzung eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-barthel-index-stairs.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-barthel-index-stairs"
      },
      "name" : "Beispiel Funktionsassessment (Barthel-Index, Treppensteigen)",
      "description" : "Einzelfunktion Treppensteigen eines Barthel-Index.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-whodas-total.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-whodas-total"
      },
      "name" : "Beispiel Funktionsassessment (WHODAS 2.0, Gesamtwert)",
      "description" : "Gesamtwert eines WHODAS 2.0 (12 Items, einfache Summe von 0 bis 48). Höhere Werte bedeuten eine stärkere Beeinträchtigung.",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-whodas-collection.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-whodas-collection"
      },
      "name" : "Beispiel Funktionsassessment (WHODAS 2.0, Gruppierung)",
      "description" : "Gruppiert das Ergebnis eines WHODAS 2.0 (12 Items).",
      "exampleCanonical" : "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-pr-symptom-functional-assessment-collection"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-blood-pressure.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-blood-pressure"
      },
      "name" : "Beispiel Messung mit Komponenten (Blutdruck)",
      "description" : "Blutdruckmessung mit systolischem und diastolischem Wert als Komponenten, konform zum FHIR-Profil Blood Pressure.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-arachnodactyly.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-arachnodactyly"
      },
      "name" : "Beispiel Phänotyp-Observation (Arachnodaktylie)",
      "description" : "Phänotyp Arachnodaktylie, kodiert mit HPO. Der Wert gibt an, dass das Merkmal vorhanden ist.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-pectus-excavatum-absent.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-pectus-excavatum-absent"
      },
      "name" : "Beispiel Phänotyp-Observation (Trichterbrust, abwesend)",
      "description" : "Phänotyp Trichterbrust (Pectus excavatum), kodiert mit HPO. Der Wert gibt an, dass das Merkmal untersucht wurde und nicht vorhanden ist.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-chestpain.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-chestpain"
      },
      "name" : "Beispiel Symptom-Observation (Brustschmerz)",
      "description" : "Symptom Brustschmerz, postkoordiniert nach dem HL7 Symptoms IG: Symptom in value, Körperstelle in bodySite, Schweregrad in component. Der ursprünglich dokumentierte präkoordinierte Code ist als zweites Coding mit userSelected angegeben.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-mii-exa-symptom-chestpain-precoordinated.html"
      }],
      "reference" : {
        "reference" : "Observation/mii-exa-symptom-chestpain-precoordinated"
      },
      "name" : "Beispiel Symptom-Observation (Brustschmerz, präkoordiniert)",
      "description" : "Symptom Brustschmerz, präkoordiniert: Ein einziger SNOMED-CT-Code enthält Symptom und Körperstelle.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-mii-exa-symptom-encounter-1.html"
      }],
      "reference" : {
        "reference" : "Encounter/mii-exa-symptom-encounter-1"
      },
      "name" : "Beispiel-Kontakt 1 (synthetisch)",
      "description" : "Synthetischer ambulanter Kontakt. Bezug: Funktionsassessments.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-mii-exa-symptom-encounter-2.html"
      }],
      "reference" : {
        "reference" : "Encounter/mii-exa-symptom-encounter-2"
      },
      "name" : "Beispiel-Kontakt 2 (synthetisch)",
      "description" : "Synthetischer ambulanter Kontakt. Bezug: Beispiele zu Brustschmerz, Blutdruck und Arachnodaktylie.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-mii-exa-symptom-encounter-3.html"
      }],
      "reference" : {
        "reference" : "Encounter/mii-exa-symptom-encounter-3"
      },
      "name" : "Beispiel-Kontakt 3 (synthetisch)",
      "description" : "Synthetischer ambulanter Kontakt. Bezug: Condition zur Vitreoretinochoroidopathie.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-mii-exa-symptom-patient-1.html"
      }],
      "reference" : {
        "reference" : "Patient/mii-exa-symptom-patient-1"
      },
      "name" : "Beispiel-Patient (synthetisch)",
      "description" : "Synthetischer Minimal-Patient, auf den die Beispiel-Observations dieses Moduls verweisen. Kein realer Patientenbezug.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-mii-exa-symptom-patient-2.html"
      }],
      "reference" : {
        "reference" : "Patient/mii-exa-symptom-patient-2"
      },
      "name" : "Beispiel-Patientin (synthetisch)",
      "description" : "Synthetische Minimal-Patientin, auf die das Beispiel der Condition dieses Moduls verweist. Kein realer Patientenbezug.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-mii-cps-symptom-capabilitystatement.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/mii-cps-symptom-capabilitystatement"
      },
      "name" : "MII CPS Symptom CapabilityStatement",
      "description" : "Das vorliegende CapabilityStatement beschreibt die Interaktionen, Profile und Suchparameter, die ein konformes System unterstützen muss, sollte oder kann, um das Modul Symptom/klinischer Phänotyp der Medizininformatik Initiative zu implementieren.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-mii-lm-symptom.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/mii-lm-symptom"
      },
      "name" : "MII LM Symptom",
      "description" : "Logische Repräsentation des Erweiterungsmoduls Symptom/klinischer Phänotyp",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-mii-pr-symptom-condition.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/mii-pr-symptom-condition"
      },
      "name" : "MII PR Symptom Condition",
      "description" : "Klinische Zustände, Probleme, Diagnosen oder andere Ereignisse und Situationen. Conditions können als Beschreibung von Krankheiten von Health Professionals dokumentiert sein. Ein Symptom wird nur dann als Condition abgebildet, wenn es längerfristig behandelt oder beobachtet wird oder für eine noch nicht gestellte Diagnose steht, sonst als Observation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-mii-pr-symptom-functional-assessment-collection.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/mii-pr-symptom-functional-assessment-collection"
      },
      "name" : "MII PR Symptom Functional Assessment Collection",
      "description" : "Gruppiert die Ergebnisse eines Assessments der Funktionsfähigkeit. Abgeleitet von der Functional Assessment Collection des HL7 Symptoms IG.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-mii-pr-symptom-functional-assessment-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/mii-pr-symptom-functional-assessment-observation"
      },
      "name" : "MII PR Symptom Functional Assessment Observation",
      "description" : "Einzelnes Ergebnis eines Assessments der Funktionsfähigkeit, z. B. ein Item oder ein Gesamtwert. Abgeleitet von der Functional Assessment Observation des HL7 Symptoms IG.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-mii-pr-symptom-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/mii-pr-symptom-observation"
      },
      "name" : "MII PR Symptom Observation",
      "description" : "Messungen oder Zuweisungen zu einem Patienten. Die meisten Beobachtungen sind einfache Entity/Value Paare, sie können aber auch komplex hierarchisch aufgebaut sein.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Parameters"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Parameters-mii-param-symptom-manifest.html"
      }],
      "reference" : {
        "reference" : "Parameters/mii-param-symptom-manifest"
      },
      "name" : "mii-param-symptom-manifest",
      "exampleBoolean" : false
    }],
    "page" : {
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "_title" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "de"
          },
          {
            "url" : "content",
            "valueString" : "Inhaltsverzeichnis"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "generation" : "html",
      "page" : [{
        "nameUrl" : "index.html",
        "title" : "Home",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Startseite"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "guidance.html",
        "title" : "Guidance",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Anleitung"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown",
        "page" : [{
          "nameUrl" : "implementer-guidance.html",
          "title" : "Guidance for Implementers",
          "_title" : {
            "extension" : [{
              "extension" : [{
                "url" : "lang",
                "valueCode" : "de"
              },
              {
                "url" : "content",
                "valueString" : "Anleitung für Implementierende"
              }],
              "url" : "http://hl7.org/fhir/StructureDefinition/translation"
            }]
          },
          "generation" : "markdown"
        },
        {
          "nameUrl" : "symptom-search.html",
          "title" : "Finding and Analyzing Symptoms",
          "_title" : {
            "extension" : [{
              "extension" : [{
                "url" : "lang",
                "valueCode" : "de"
              },
              {
                "url" : "content",
                "valueString" : "Symptome finden und auswerten"
              }],
              "url" : "http://hl7.org/fhir/StructureDefinition/translation"
            }]
          },
          "generation" : "markdown"
        },
        {
          "nameUrl" : "uml-diagrams.html",
          "title" : "UML Diagrams",
          "_title" : {
            "extension" : [{
              "extension" : [{
                "url" : "lang",
                "valueCode" : "de"
              },
              {
                "url" : "content",
                "valueString" : "UML-Diagramme"
              }],
              "url" : "http://hl7.org/fhir/StructureDefinition/translation"
            }]
          },
          "generation" : "markdown"
        }]
      },
      {
        "nameUrl" : "security-and-privacy.html",
        "title" : "Security and Privacy",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Sicherheit und Datenschutz"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "profiles.html",
        "title" : "Profiles",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Profile"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "capability-statements.html",
        "title" : "Capability Statements",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "CapabilityStatements"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "logical-models.html",
        "title" : "Logical Models",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Logische Modelle"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "examples.html",
        "title" : "Examples",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Beispiele"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "downloads.html",
        "title" : "Downloads",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Downloads"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "changes.html",
        "title" : "Changelog",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Änderungshistorie"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "version-history.html",
        "title" : "Versioning",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Versionierung"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "ImplementationGuide-mii-ig-symptom.html",
        "title" : "MII ImplementationGuide Resource",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "MII ImplementationGuide Ressource"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "translationinfo.html",
        "title" : "Translation Information",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "de"
            },
            {
              "url" : "content",
              "valueString" : "Hinweise zur Übersetzung"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/predefined-resources"
    },
    {
      "code" : "path-pages",
      "value" : "input/intro-notes"
    },
    {
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "input/assets"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
