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
| [Example phenotype Observation (pectus excavatum, absent)](Observation-mii-exa-symptom-pectus-excavatum-absent.html) | Observation | Phenotype that was examined and is not present (LOINC `LA9634-2` "Absent") |
| [Example measurement with components (blood pressure)](Observation-mii-exa-symptom-blood-pressure.html) | Observation | Systolic and diastolic values as components, conforms to the FHIR profile Blood Pressure |
| [Example Condition (recurrent chest pain)](Condition-mii-exa-symptom-chestpain-condition.html) | Condition | Symptom that is tracked over a longer period without a diagnosis. `evidence.detail` refers to the chest pain Observation, and `onsetPeriod` states when the symptom began |
| [Example Condition (vitreoretinochoroidopathy)](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html) | Condition | Clinical state whose onset is given as a life phase (childhood) in `onsetRange` |
| [Example functional assessment (Barthel index, grouping)](Observation-mii-exa-symptom-barthel-index-collection.html) | Observation | Grouping that follows the Functional Assessment Collection of the HL7 Symptoms IG, refers to the total score and ten single functions |
| [Example functional assessment (Barthel index, total score)](Observation-mii-exa-symptom-barthel-index-total.html) | Observation | Total score that follows the Functional Assessment Observation, with ICF categories |
| [Example functional assessment (WHODAS 2.0, grouping)](Observation-mii-exa-symptom-whodas-collection.html) | Observation | Grouping of a 12-item WHODAS 2.0, refers to the total score |
| [Example functional assessment (WHODAS 2.0, total score)](Observation-mii-exa-symptom-whodas-total.html) | Observation | Total score as a simple sum from 0 to 48 |

The examples illustrate the scenarios on the [Guidance](guidance.html) page.
[Patient journey](guidance.html#patient-journey) explains step by step how they fit
together.
`meta.profile` is only given where a published concrete profile applies. The two
Conditions have none, because the profiles of this module are abstract. The two
phenotype Observations are coded with HPO and conform to the Phenotype Observation
profile of the [Phenomics Exchange IG](https://hl7.org/fhir/uv/phenomics-exchange/2026Jan/en/).
They do not declare it, because that guide is only a ballot version (1.0.0-ballot)
and may still change. The patients and encounters conform to
the profiles `Patient` and `KontaktGesundheitseinrichtung` of the Basis module
2027.0.0. All examples are
synthetic and labeled as test data in `meta.security` (`HTEST`).

Each artifact page shows the example instance in its *XML* and *JSON* tabs.
