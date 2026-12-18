<!-- markdownlint-disable MD041 -->

> This module contains
> the following example instances. Since the profiles MII PR Symptom Observation
> and MII PR Symptom Condition are marked **abstract**, their examples are
> instances of the FHIR base resources Observation and Condition (see the note
> on the profile pages).
{: .ig-highlight .ig-highlight-blue}

| Example | Type | Description |
|----------|-----|--------------|
| [Example symptom Observation (chest pain)](Observation-mii-exa-symptom-chestpain.html) | Observation | Postcoordinated symptom that conforms to Symptom Observation of the HL7 Symptoms IG, with body site, severity and the original precoordinated code |
| [Example symptom Observation (chest pain, precoordinated)](Observation-mii-exa-symptom-chestpain-precoordinated.html) | Observation | The same symptom with a single precoordinated SNOMED CT code |
| [Example phenotype Observation (arachnodactyly)](Observation-mii-exa-symptom-arachnodactyly.html) | Observation | Phenotype Observation with a presence/absence statement (LOINC `LA9633-4` "Present" from the answer list LL1937-3) |
| [Example Condition (vitreoretinochoroidopathy)](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html) | Condition | Condition resource for a clinical state |
| [Example functional assessment (Barthel index, grouping)](Observation-mii-exa-symptom-barthel-index-collection.html) | Observation | Grouping that follows the Functional Assessment Collection of the HL7 Symptoms IG, refers to the total score and ten single functions |
| [Example functional assessment (Barthel index, total score)](Observation-mii-exa-symptom-barthel-index-total.html) | Observation | Total score that follows the Functional Assessment Observation, with ICF categories |
| [Example functional assessment (WHODAS 2.0, grouping)](Observation-mii-exa-symptom-whodas-collection.html) | Observation | Grouping of a 12-item WHODAS 2.0, refers to the total score |
| [Example functional assessment (WHODAS 2.0, total score)](Observation-mii-exa-symptom-whodas-total.html) | Observation | Total score as a simple sum from 0 to 48 |

Each artifact page shows the example instance in its *XML* and *JSON* tabs.
