<!-- markdownlint-disable MD041 -->

> This page describes
> scenarios for applying the Symptoms/clinical phenotype module. The
> subject-matter relationships to other KDS modules are described in the
> [Guidance for Implementers](implementer-guidance.html); the information
> model on the pages [Logical Models](logical-models.html) and
> [UML Diagrams](uml-diagrams.html).
> [Patient journey](#patient-journey) shows how the example instances fit together.
{: .ig-highlight .ig-highlight-blue}

### Description of scenarios for applying the modules

#### Measurements/observations

1. Heart rate = 80/min
2. QT interval = 400 ms
3. Body weight = 80 kg
4. Systolic blood pressure = 150 mm Hg
5. Laboratory values (these would rather be represented in the corresponding
   KDS Laboratory module)
6. Bone density, T-score < - 2.5
7. Clinical signs: abdominal tension, distended jugular veins
8. Clinical scores: APGAR score, Glasgow Coma Score
9. Personal characteristics: hair, eye and skin color
10. (Social) history: tobacco use, family support,
    cognitive status
11. Characteristics such as pregnancy status

#### Composite measurements/observations

Measurements that belong together in content can be represented as components
of a superordinate measurement:

12. Parameters of a pulmonary function test before and after bronchospasmolysis
13. Blood pressure measurements, systolic/diastolic or before and after
    exercise

Example: [blood pressure](Observation-mii-exa-symptom-blood-pressure.html) with systolic and diastolic
components.

The reference structure of clinically related measurements can be represented
by hierarchical linking into part–whole structures. Likewise, the type of
measurement and the performance of measurements (Procedure) can be represented
in the Observation.

#### Findings and diagnoses (determined by physicians)

1. Heart rate (age-appropriate) within the normal range
2. QT interval within the normal range
3. Traffic accident
4. Risk of falls
5. Former smoker
6. Familial risk of cardiovascular disease
7. Increased burden of communicable diseases
8. Risk of specific infections after a stay abroad
9. Diagnoses: diabetes, tumor with location (but would usually be
   represented in the corresponding KDS module)

The distinction between findings (Condition) and measurements/observations
(Observation) is often not exactly possible; in the borderline area a
representation as Observation would often be preferred over the Condition. A
determination can only be made for a concrete application context (in a
specific implementation guide).

#### Measurement and associated finding

Findings can be related to the evidence / the reason (the
observation/measurement):

1. Heart rate at 80/min within the normal range
2. Body weight (80 kg) at body height (180 cm) within the normal range

Example: the Condition [recurrent chest pain](Condition-mii-exa-symptom-chestpain-condition.html) refers to
the underlying Observation in `evidence.detail`.

#### Symptoms (reported by patients)

Reported symptoms are usually represented as Observations, see
[Symptom as Observation or Condition](profiles.html#symptom-as-observation-or-condition).

1. Cough
2. Hoarseness
3. Shortness of breath (on exertion)
4. Weakness, fatigue
5. Pain (in the legs (after walking 50 m))
6. Low mood
7. Injury (to the hand (after a sports accident))
8. Headache
9. Nausea
10. Vomiting
11. Dizziness
12. Unconsciousness

Example: [chest pain](Observation-mii-exa-symptom-chestpain.html).

#### Groups/complexes of symptoms/clinical signs

Symptoms/clinical signs can be combined into related symptom complexes
(syndromes).

1. Ptosis, miosis, enophthalmos ⇒ Horner syndrome
2. SARS

### Patient journey

The [example instances](examples.html) of a synthetic
[patient](Patient-mii-exa-symptom-patient-1.html) show how the scenarios work together. Each step links to the
instances to follow.

| Step | What happens | How it is represented |
|------|--------------|-----------------------|
| 1. March 10, 2026: [first contact](Encounter-mii-exa-symptom-encounter-1.html) | The patient's functioning is assessed. | The [Barthel index](Observation-mii-exa-symptom-barthel-index-collection.html) groups the [total score](Observation-mii-exa-symptom-barthel-index-total.html) and ten single functions with `hasMember`. The result of the [WHODAS 2.0](Observation-mii-exa-symptom-whodas-collection.html) is recorded in the same way. |
| 2. September 2026 | Chest pain occurs for the first time. The exact day is not known. | This is recorded later, in `onsetPeriod` of the Condition in step 4. |
| 3. November 30, 2026: [second contact](Encounter-mii-exa-symptom-encounter-2.html) | The patient reports chest pain. Blood pressure is measured, and long, slender fingers are noticed. A funnel chest is ruled out. | Four Observations: [chest pain](Observation-mii-exa-symptom-chestpain.html) as a symptom, [blood pressure](Observation-mii-exa-symptom-blood-pressure.html) with components, [arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.html) as a present phenotype and [pectus excavatum](Observation-mii-exa-symptom-pectus-excavatum-absent.html) as an absent phenotype, both coded with HPO. |
| 4. Same contact | The pain keeps recurring, and there is no diagnosis yet. It is to be tracked over a longer period. | In addition to the Observation, a Condition: [recurrent chest pain](Condition-mii-exa-symptom-chestpain-condition.html). `evidence.detail` refers to the chest pain Observation from step 3. |

All instances refer to the patient in `subject` and to the contact in
`encounter`. The following search returns the Condition together with its
underlying Observation and the contact:

```
GET [base]/Condition?patient=mii-exa-symptom-patient-1&_include=Condition:evidence-detail&_include=Condition:encounter
```

Two examples are not part of this journey:

- [Chest pain, precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.html) is an alternative
  representation of the symptom from step 3, not a second symptom. See
  [Finding and Analyzing Symptoms](symptom-search.html).
- [Vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html) belongs to a
  [second patient](Patient-mii-exa-symptom-patient-2.html). It shows how to state a life phase if the exact onset
  is not known.
