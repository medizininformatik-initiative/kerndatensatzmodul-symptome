<!-- markdownlint-disable MD041 -->
<!-- TODO:REVIEW — MACHINE TRANSLATION of input/pagecontent/examples.md
     (DE-first migration 2026-08-31). Review at Gate C before release. -->

<!-- DERIVED:summary source=none gate=B -->
> **Written during migration - review before release.** This module contains
> the following example instances. Since the profiles MII PR Symptom Observation
> and MII PR Symptom Condition are marked **abstract**, their examples are
> instances of the FHIR base resources Observation and Condition (see the note
> on the profile pages).
{: .ig-highlight .ig-highlight-blue}

<!-- GENERATED from fsh-generated/resources (example instances; replaces the
     scaffold's starter table which linked the deleted example-patient). -->

| Example | Type | Description |
|----------|-----|--------------|
| [Example symptom Observation (chest pain)](Observation-mii-exa-symptom-chestpain.html) | Observation | Symptom Observation with LOINC code `75325-1` (Symptom) and a SNOMED CT value |
| [Example phenotype Observation (arachnodactyly)](Observation-mii-exa-symptom-arachnodactyly.html) | Observation | Phenotype Observation with a presence/absence statement (LOINC LL1937-3) |
| [Example Condition (vitreoretinochoroidopathy)](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html) | Condition | Condition resource for a clinical state |
| [Example functional assessment (Barthel index, grouping)](Observation-mii-exa-symptom-barthel-index-collection.html) | Observation | Grouping that follows the Functional Assessment Collection of the HL7 Symptoms IG, refers to the total score and ten single functions |
| [Example functional assessment (Barthel index, total score)](Observation-mii-exa-symptom-barthel-index-total.html) | Observation | Total score that follows the Functional Assessment Observation, with ICF categories |
| [Example functional assessment (WHODAS 2.0, grouping)](Observation-mii-exa-symptom-whodas-collection.html) | Observation | Grouping of a 12-item WHODAS 2.0, refers to the total score |
| [Example functional assessment (WHODAS 2.0, total score)](Observation-mii-exa-symptom-whodas-total.html) | Observation | Total score as a simple sum from 0 to 48 |

Each artifact page shows the example instance in its *XML* and *JSON* tabs.