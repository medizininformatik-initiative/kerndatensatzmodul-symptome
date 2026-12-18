# Guidance - MII IG Symptom v2027.0.0

## Guidance

> This page describes scenarios for applying the Symptoms/clinical phenotype module. The subject-matter relationships to other KDS modules are described in the [Guidance for Implementers](implementer-guidance.md); the information model on the pages [Logical Models](logical-models.md) and [UML Diagrams](uml-diagrams.md). [Patient journey](#patient-journey) shows how the example instances fit together.

### Description of scenarios for applying the modules

#### Measurements/observations

1. Heart rate = 80/min
1. QT interval = 400 ms
1. Body weight = 80 kg
1. Systolic blood pressure = 150 mm Hg
1. Laboratory values (these would rather be represented in the corresponding KDS Laboratory module)
1. Bone density, T-score < - 2.5
1. Clinical signs: abdominal tension, distended jugular veins
1. Clinical scores: APGAR score, Glasgow Coma Score
1. Personal characteristics: hair, eye and skin color
1. (Social) history: tobacco use, family support, cognitive status
1. Characteristics such as pregnancy status

#### Composite measurements/observations

Measurements that belong together in content can be represented as components of a superordinate measurement:

1. Parameters of a pulmonary function test before and after bronchospasmolysis
1. Blood pressure measurements, systolic/diastolic or before and after exercise

Example: [blood pressure](Observation-mii-exa-symptom-blood-pressure.md) with systolic and diastolic components.

The reference structure of clinically related measurements can be represented by hierarchical linking into part–whole structures. Likewise, the type of measurement and the performance of measurements (Procedure) can be represented in the Observation.

#### Findings and diagnoses (determined by physicians)

1. Heart rate (age-appropriate) within the normal range
1. QT interval within the normal range
1. Traffic accident
1. Risk of falls
1. Former smoker
1. Familial risk of cardiovascular disease
1. Increased burden of communicable diseases
1. Risk of specific infections after a stay abroad
1. Diagnoses: diabetes, tumor with location (but would usually be represented in the corresponding KDS module)

The distinction between findings (Condition) and measurements/observations (Observation) is often not exactly possible; in the borderline area a representation as Observation would often be preferred over the Condition. A determination can only be made for a concrete application context (in a specific implementation guide).

#### Measurement and associated finding

Findings can be related to the evidence / the reason (the observation/measurement):

1. Heart rate at 80/min within the normal range
1. Body weight (80 kg) at body height (180 cm) within the normal range

Example: the Condition [recurrent chest pain](Condition-mii-exa-symptom-chestpain-condition.md) refers to the underlying Observation in `evidence.detail`.

#### Symptoms (reported by patients)

Reported symptoms are usually represented as Observations, see [Symptom as Observation or Condition](profiles.md#symptom-as-observation-or-condition).

1. Cough
1. Hoarseness
1. Shortness of breath (on exertion)
1. Weakness, fatigue
1. Pain (in the legs (after walking 50 m))
1. Low mood
1. Injury (to the hand (after a sports accident))
1. Headache
1. Nausea
1. Vomiting
1. Dizziness
1. Unconsciousness

Example: [chest pain](Observation-mii-exa-symptom-chestpain.md).

#### Groups/complexes of symptoms/clinical signs

Symptoms/clinical signs can be combined into related symptom complexes (syndromes).

1. Ptosis, miosis, enophthalmos ⇒ Horner syndrome
1. SARS

### Patient journey

The [example instances](examples.md) of a synthetic [patient](Patient-mii-exa-symptom-patient-1.md) show how the scenarios work together. Each step links to the instances to follow.

| | | |
| :--- | :--- | :--- |
| 1. March 10, 2026:[first contact](Encounter-mii-exa-symptom-encounter-1.md) | The patient's functioning is assessed. | The[Barthel index](Observation-mii-exa-symptom-barthel-index-collection.md)groups the[total score](Observation-mii-exa-symptom-barthel-index-total.md)and ten single functions with`hasMember`. The result of the[WHODAS 2.0](Observation-mii-exa-symptom-whodas-collection.md)is recorded in the same way. |
| 2. September 2026 | Chest pain occurs for the first time. The exact day is not known. | This is recorded later, in`onsetPeriod`of the Condition in step 4. |
| 3. November 30, 2026:[second contact](Encounter-mii-exa-symptom-encounter-2.md) | The patient reports chest pain. Blood pressure is measured, and long, slender fingers are noticed. A funnel chest is ruled out. | Four Observations:[chest pain](Observation-mii-exa-symptom-chestpain.md)as a symptom,[blood pressure](Observation-mii-exa-symptom-blood-pressure.md)with components,[arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.md)as a present phenotype and[pectus excavatum](Observation-mii-exa-symptom-pectus-excavatum-absent.md)as an absent phenotype, both coded with HPO. |
| 4. Same contact | The pain keeps recurring, and there is no diagnosis yet. It is to be tracked over a longer period. | In addition to the Observation, a Condition:[recurrent chest pain](Condition-mii-exa-symptom-chestpain-condition.md).`evidence.detail`refers to the chest pain Observation from step 3. |

All instances refer to the patient in `subject` and to the contact in `encounter`. The following search returns the Condition together with its underlying Observation and the contact:

```
GET [base]/Condition?patient=mii-exa-symptom-patient-1&_include=Condition:evidence-detail&_include=Condition:encounter

```

Two examples are not part of this journey:

* [Chest pain, precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.md) is an alternative representation of the symptom from step 3, not a second symptom. See [Finding and Analyzing Symptoms](symptom-search.md).
* [Vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.md) belongs to a [second patient](Patient-mii-exa-symptom-patient-2.md). It shows how to state a life phase if the exact onset is not known.

