<!-- markdownlint-disable MD041 -->

### FHIR profiles

Wherever possible, the work on the core data set specifications is based on
international standards and terminologies. The
[International Patient Summary](http://hl7.org/fhir/uv/ips/history.html)
deserves particular mention here. Adaptation to the general conditions of the
German health care system is achieved by using the
[German base profiles](https://ig.fhir.de/basisprofile-de/1.6.0/Home.html) of
HL7 Germany.

All elements of the core data set, adapted to the details and requirements of
the use cases of the Medical Informatics Initiative, are described below in
the form of FHIR StructureDefinitions. The necessity of adapting the FHIR
profiles is explained in textual form beneath the respective profiles.

<div class="ig-highlight ig-highlight-orange">
<h4>Mandatory / must-support elements</h4>
<p>For mandatory or must-support elements, reference is made to the
corresponding
<a href="https://hl7.org/fhir/uv/ips/design.html#must-support">IPS rules</a>,
which also apply to this implementation guide.</p>
</div>

> This module's
> profiles:
> **[MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html)**
> — abstract profile for observations (symptoms, measurements, phenotypes) ·
> **[MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html)**
> — abstract profile for clinical states, problems and diagnoses ·
> **[MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.html)**
> — groups the results of a functional assessment ·
> **[MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.html)**
> — single result of a functional assessment.
{: .ig-highlight .ig-highlight-blue}

### Abstract profiles

The profiles MII PR Symptom Observation and MII PR Symptom Condition are
deliberately abstract. They define a common basis for symptoms, measurements,
phenotypes and clinical states. The module has not yet had enough discussion to
define more specific profiles.

- **Symptoms**: the profiles
  [Symptom Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomObservation.html)
  and
  [Symptom Absent Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomAbsentObservation.html)
  of the HL7 Symptoms IG SHOULD be used. That guide applies internationally
  (universal realm), and its profiles are compatible with MII PR Symptom
  Observation.
- **Other use cases**: other modules or projects derive concrete profiles from
  the abstract profiles.

Conformance is declared and validated against these concrete profiles.

### Relationship between Observation and Condition

**Note**: The content of this section is based on the
[HL7 FHIR Symptoms Implementation Guide](https://hl7.org/fhir/uv/symptoms/STU1/en/diagnosis.html).
It is published as STU 1 (version 1.0.0) and serves as a template for this
guide.

#### Relationship between symptoms and diagnoses

In clinical documentation, symptoms represent the subjective evidence of a
health condition, typically experienced and reported by the patient (e.g.
"fatigue", "chest pain", "nausea"). Diagnoses, on the other hand, represent
the clinical interpretation or determination of an underlying disease that
explains one or more symptoms or findings (e.g. "pneumonia", "myocardial
infarction", "anemia").

Within FHIR, these two kinds of information are represented by different but
complementary resources:

| Clinical concept | FHIR resource | Terminologies | Description |
|---------------------|----------------|---------------|--------------|
| Symptom | Observation | SNOMED CT, LOINC | Captures the presence, absence, severity or characteristics of a symptom as reported by the patient or observed by a clinician. |
| Diagnosis | Condition | SNOMED CT, ICD-10, ICD-11 | Represents the clinician's diagnostic conclusion or disease identification that explains one or more symptoms and findings. |

Both resource types can coexist within a patient record and are frequently
linked to support clinical reasoning, quality measurement and clinical
decision support use cases.

#### Symptom as Observation or Condition

As in the Symptoms IG, a symptom SHOULD be represented as an **Observation**,
whether it is reported by the patient or observed by a health professional. The
FHIR specification describes when a symptom is represented as a **Condition**
instead ([Condition, Boundaries and Relationships](https://hl7.org/fhir/R4/condition.html#bnr)):

> Use the Observation resource when a symptom is resolved without long term
> management, tracking, or when a symptom contributes to the establishment of a
> condition.
>
> Use Condition when a symptom requires long term management, tracking, or is
> used as a proxy for a diagnosis or problem that is not yet determined.

| Situation | Resource | Example |
|-----------|----------|---------|
| The symptom resolves without long-term management or tracking | Observation | Headache for one day |
| The symptom contributes to establishing a diagnosis | Observation | Headache that leads to the diagnosis of meningitis (Condition) |
| The symptom requires long-term management or tracking | Condition | Persistent headache under treatment |
| The symptom stands in for a diagnosis that is not yet determined | Condition | Persistent fever of unknown cause |

Who states the symptom does not determine the resource.

#### Precoordinated and postcoordinated symptoms

A precoordinated code combines several details, e.g. "chest pain" contains the
symptom and the body site. For symptom Observations, this guide follows the
Symptoms IG, which recommends **postcoordination** and provides a
[table with further examples](https://hl7.org/fhir/uv/symptoms/STU1/en/index.html#from-pre-coordinated-to-post-coordinated-best-practices-for-symptom-data-exchange):

- The symptom SHOULD be given in `valueCodeableConcept`, and details in their
  own elements: the body site in `bodySite`, others such as the severity in
  `component`.
- If the symptom was originally documented with a precoordinated code or as
  text, this original SHALL be kept
  ([Symptoms Sending](https://hl7.org/fhir/uv/symptoms/STU1/en/exchange.html#symptoms-sending)):
  as an additional `Coding` with `userSelected = true`, or in
  `valueCodeableConcept.text`.

Examples with SNOMED CT:

| Precoordinated code | `valueCodeableConcept` | `bodySite` |
|---------------------|------------------------|------------|
| `29857009` Chest pain | `22253000` Pain | `51185008` Thoracic structure |
| `25064002` Headache | `22253000` Pain | `69536005` Head structure |
| `10601006` Pain in lower limb | `22253000` Pain | `61685007` Lower limb structure |

The instance
[mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.html) shows the
first row in full. [Finding and Analyzing Symptoms](symptom-search.html) compares it
with the precoordinated variant and describes how to find both.

#### Linking symptoms and diagnoses in FHIR

FHIR offers several mechanisms for establishing relationships between
Observations representing symptoms and Conditions representing diagnoses.

##### Condition.evidence.detail

The primary mechanism for linking a Condition to supporting evidence is the
`Condition.evidence.detail` element. This allows a Condition to reference one
or more Observations (symptoms, test results or other findings) that
contributed to the diagnostic conclusion. This element is authoritative: if a
symptom supports a diagnosis, the link SHALL be recorded here.

##### Observation extension: associatedSymptomOrCondition

The optional `associatedSymptomOrCondition` extension links a symptom to other
symptoms that occur together with it, or to a known or suspected Condition to
which it relates. It may also state the reverse of `Condition.evidence.detail`,
but does not replace that link and SHALL NOT contradict it. The slice matches the
[Symptom Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomObservation.html)
of the HL7 Symptoms IG.

#### Conceptual model

```
Patient experience → Symptom (Observation) → Clinical interpretation → Diagnosis (Condition)
```

- **Symptoms (Observations)** provide the evidence-based foundation for
  diagnostic reasoning.
- **Diagnoses (Conditions)** represent the resulting clinical interpretation
  and frequently reference the Observations that support them.

#### Implementation notes

- **Traceability**: Use `Condition.evidence.detail` to maintain a traceable,
  computable link between diagnostic conclusions and their supporting
  findings.
- **Symptom clustering**: Multiple symptom Observations can be grouped using
  `Observation.hasMember`, or captured together via a
  `Questionnaire`/`QuestionnaireResponse` or an Observation panel.
- **Temporal context**: Add `effective[x]` elements to Observations and
  Conditions to correctly reflect timing and sequence.
- **Provenance & certainty**: Capture the provenance (who documented the
  symptom) and the certainty/verification status of the Condition (e.g.
  `Condition.verificationStatus`) to clarify whether a diagnosis is
  provisional, confirmed or refuted.
- **Terminology alignment**: Prefer SNOMED CT for clinical concepts (symptoms
  and conditions) to enable semantic linking. Use LOINC for structured
  instruments or patient-reported measurements where appropriate. Use
  ICD-10/ICD-11 for billing/classification purposes while clinical codes are
  retained for interoperability.
- **Multiplicity**: A single Observation (symptom) can corroborate several
  Conditions; likewise, a single Condition can be supported by several
  Observations.

#### Summary

| Aspect | Symptom | Diagnosis |
|--------|---------|----------|
| Clinical nature | Experienced or observed manifestation | Underlying cause or interpretation |
| Primary FHIR resource | Observation | Condition |
| Relationship element | Observation.extension:associatedSymptomOrCondition (optional) | Condition.evidence.detail |
| Typical codes | SNOMED CT (e.g. chest pain), LOINC (e.g. nausea severity) | SNOMED CT, ICD-10 (e.g. pneumonia, migraine) |
| Example relationship | A symptom occurs together with other symptoms or relates to a Condition | A Condition references several supporting Observations |

#### Best practice

Use `Condition.evidence.detail` to link Conditions to the Observations
(symptoms) that support them. Optionally, use
`Observation.extension:associatedSymptomOrCondition` in addition to state the
reverse relationship. `evidence.detail` remains authoritative. Ensure consistent coding, provenance and temporal alignment to
support computable reasoning and interoperability.
