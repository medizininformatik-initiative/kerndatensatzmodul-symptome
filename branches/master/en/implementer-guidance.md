# Guidance for Implementers - MII IG Symptom v2027.0.0-ballot

## Guidance for Implementers

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

### Context in the overall project / relations to other modules

The variety of summarizing clinical statements about findings, measurements and the status of patients — such as examination results, current and historical diseases, symptoms and possibly also disease predispositions — cannot be represented with the Diagnosis module or specific extension modules alone. The summarizing statements/designations about states originate from different sources such as observations, examinations and self- or third-party anamneses. Further sources can be observations and clinical states derived algorithmically by means of NLP or mathematical models. Statements about observations and clinical states are currently needed in individual consortium use cases (e.g. the SMITH phenotyping pipeline) and the overarching joint projects CORD_MI, POLAR_MI and COVID-19-associated projects.

Conditions are health statuses (such as symptoms of a disease or diagnoses) expressed by patients or assigned by physicians. They are specified by a single code, e.g. from the findings hierarchy of SNOMED CT.

Observations are observations that are usually collected by physicians in a diagnostic process or measured by sensors, and always consist of a code/value pair. The code specifies what is measured/observed (e.g. heart rate, skin color, weight, temperature). The value specifies the measured value (e.g. 80, pale, 80.5 kg, 37.0 ˚C). It can take different scale levels and have corresponding units.

The Symptom/phenotype module is always used when there is (as yet) no specific module for a Condition or Observation. The Symptom/phenotype module is to be understood as a template for module authors for modeling diagnoses, symptoms and observations, applied in superordinate modules so that consistency of Condition and Observation can be maintained across modules.

1. Diagnoses can be represented in a differentiated way in the Symptom/clinical phenotype module. It must therefore be evaluated in parallel with entries in the Diagnosis module. In contrast to the Diagnosis module, the Symptom/phenotype module does not prescribe a terminology system for the code with which a Condition is to be coded, in order to allow the greatest possible flexibility.
1. The Laboratory module contains observations in the form of laboratory findings and is generally to be preferred for laboratory values. If laboratory values for a complex phenotype are also represented via the Symptom/clinical phenotype module, it must be evaluated in parallel.
1. Where coded findings/observations exist in specific modules intended for them, entries in the Symptom/clinical phenotype module count as additional (supplementary) information.
1. The Symptom/clinical phenotype module is generally subordinate to specific modules. It can serve to represent clinical information that is not specifically represented. It must always be examined in a specific application context whether and how the Symptom/clinical phenotype module can and should be used.

1. Family relationships, which are important for family anamneses and the description of hereditary diseases, are not represented in this module.

#### Relationship to the Person module

The assignment of symptoms/phenotypes to a patient is made via references from the Symptom/clinical phenotype module to the MODULE [PERSON](https://medizininformatik-initiative.github.io/kerndatensatz-basis/2026.0.0).

### Functioning and disability (ICF)

For assessments of functioning, this module derives two profiles from the HL7 Symptoms IG (version 1.0.0). Conformant instances therefore also conform to the Symptoms IG.

| | | |
| :--- | :--- | :--- |
| [Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.md) | [Symptoms IG](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-FunctionalAssessmentCollection.html) | groups the results through`hasMember`, has no`value[x]`or`component`itself |
| [Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.md) | [Symptoms IG](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-FunctionalAssessmentObservation.html) | holds exactly one result in`value[x]` |

The pattern originates from the US [PACIO Personal Functioning and Engagement IG](https://hl7.org/fhir/us/pacio-pfe/STU2/) (PFE, version 2.0.0). The Symptoms IG made its profiles usable internationally by removing the references to US Core. The PFE IG offers additional guidance and examples.

| | |
| :--- | :--- |
| `category` | `survey`and the ICF categories concerned (`http://hl7.org/fhir/sid/icf`) |
| `code` | the instrument in the Collection, the single item or total score in the Observation, e.g. with LOINC |
| `value[x]` | the result, only in the Functional Assessment Observation |
| `derivedFrom` | the QuestionnaireResponse, if there is one |
| `performer` | the person who conducted the assessment, mandatory in the Symptoms IG (1..1) |

If `performer` is not transmitted for privacy reasons, the element contains only the extension [data-absent-reason](http://hl7.org/fhir/StructureDefinition/data-absent-reason) with the value `masked`. The instance then still conforms to the Symptoms IG.

**Barthel index example:** [grouping](Observation-mii-exa-symptom-barthel-index-collection.md) and [total score](Observation-mii-exa-symptom-barthel-index-total.md), plus the ten single functions. The LOINC codes match the KBV care transfer form (Überleitungsbogen), the ICF categories follow the [mapping of the PFE IG](https://hl7.org/fhir/us/pacio-pfe/3.0.0-202609-ballot/ConceptMap-LOINCtoICFBarthel.html) (ballot version 3.0.0). The exception is climbing stairs, coded as `d4551`, because ICF 2005 does not contain `d451`.

**WHODAS 2.0 example:** [grouping](Observation-mii-exa-symptom-whodas-collection.md) and [total score](Observation-mii-exa-symptom-whodas-total.md) of the 12-item version. The European set of common data elements for rare diseases ([ERDRI-CDS](https://eu-rd-platform.jrc.ec.europa.eu/sites/default/files/CDS/EU_RD_Platform_CDS_Final.pdf), element 8.1) asks for a disability profile or score according to ICF and refers to WHODAS for this.

**ICF qualifiers:** Rating an ICF category directly with WHO qualifiers, e.g. `d450.32` for performance and capacity in walking, is currently not covered.

**Impact of a symptom:** If a symptom impairs functioning, the [Symptom Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomObservation.html) of the Symptoms IG provides the component `impact`. Its code is an ICF category; the component can refer to a Functional Assessment Collection.

**Disability as a finding:** A disability or functional disorder established by a physician is a Condition. It can refer to the assessment through `evidence.detail`. An ICF category alone is not suitable as `Condition.code`, because ICF codes without a qualifier do not state whether a problem exists.

**Questionnaires:** The questionnaires themselves and the answers given by patients, e.g. for EQ-5D or WHODAS, are covered by the [PROMs module](https://medizininformatik-initiative.github.io/kerndatensatzmodul-proms/2027.0.0-ballot/).

**ICF edition:** BfArM publishes the 2005 edition. Other terminology servers provide a different edition under the same URL, e.g. 2017. The edition used should therefore be stated in `Coding.version`.

