<!-- markdownlint-disable MD041 -->

### Release notes

**Version 2027.0.0** — 2026-12-18

Final release, approved on 2026-12-18.

<!-- From 2027.0.0 on, every bullet starts with a link to the affected artifact(s). -->

Breaking changes compared with 2024.0.0-ballot. They were introduced with 2027.0.0-ballot, whose
changelog does not mark them as breaking or omits them ([HDB-1096](https://hl7germany.atlassian.net/browse/HDB-1096)).

* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) — **breaking:** the canonical URLs changed from
  `https://www.medizininformatik-initiative.de/fhir/ext/modul-symptom/…` to
  `https://www.medizininformatik-initiative.de/fhir/modul-symptom/…`. The last part of each URL is
  unchanged, for example `StructureDefinition/finding-condition`. *Migration:* replace the old URLs
  wherever they are used, for example in `baseDefinition`, `meta.profile`,
  `CapabilityStatement.instantiates` and searches with `_profile`. The clinical content of the data
  does not change.
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — **breaking:** both profiles are abstract. Instances can no longer be
  validated directly against them. *Migration:* remove the two profiles from `meta.profile` and
  declare a concrete profile instead, for example one from the HL7 Symptoms IG or a profile derived
  from them, see [Abstract profiles](profiles.html#abstract-profiles).
* `Changed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — **breaking:** the canonical URL changed from
  `https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/StructureDefinition/LogicalModel/Symptom`
  to `https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-lm-symptom`.
  Four elements were renamed: `vonAm` and `bis` in `Condition.KlinischRelevanterZeitraum.Zeitraum`,
  and `Startzeitpunkt` and `Endzeitpunkt` in `Observation.Zeitspanne`, are now `start` and `end`.
  *Migration:* adapt mappings that refer to the logical model. FHIR data is not affected.

Further changes since 2024.0.0-ballot:

* `Removed`: Glasgow Coma Score profile with its three value sets. All four had the status `draft`
  and were never active. Existing data stays valid as FHIR Observations.
* `Added`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — optional extension `associatedSymptomOrCondition`.
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — `subject` no longer requires the data type profile `MII-Reference`.

Changes from the ballot reconciliation of 2027.0.0-ballot:

* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — the `bodySite` extension is no longer restricted to the BodyStructure
  EU Core profile and allows any BodyStructure. Instances that conform to the ballot version stay
  conformant. The dependency `hl7.fhir.eu.base` is dropped ([HDB-1074](https://hl7germany.atlassian.net/browse/HDB-1074)).
* `Added`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — optional slices on `code.coding` document the system URLs of common code
  systems: `sct`, `icd10-gm`, `alpha-id` and `orphanet` (named as in the Diagnosis module), `hpo`
  and `meddra` in the Condition profile, `hpo` in the Observation profile. They carry no bindings,
  and other code systems stay allowed ([HDB-1082](https://hl7germany.atlassian.net/browse/HDB-1082), [HDB-1083](https://hl7germany.atlassian.net/browse/HDB-1083)).
* `Added`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — an optional slice `snomed-ct` on `bodySite.coding`, named as in the Diagnosis
  module, documents the system URL. It carries no binding, and other code systems stay
  allowed ([HDB-1095](https://hl7germany.atlassian.net/browse/HDB-1095)).
* `Changed`: [Profiles](profiles.html#symptom-as-observation-or-condition), [Home](index.html), [Guidance for Implementers](implementer-guidance.html), [Guidance](guidance.html) —
  one rule for symptoms, based on the HL7 Symptoms IG 1.0.0 and the FHIR R4 specification: a symptom
  is an Observation. It is a Condition only if it requires long-term management or tracking or
  stands in for a diagnosis that is not yet determined. Contradicting statements on the pages and in
  the descriptions of the Condition profile and the logical model are corrected ([HDB-1080](https://hl7germany.atlassian.net/browse/HDB-1080)).
* `Changed`: [Guidance for Implementers](implementer-guidance.html) — relationship to the Diagnosis
  module clarified: diagnoses coded with ICD-10-GM are provided according to the Diagnosis module.
  A new section explains that modules are not mutually exclusive and that
  neither a profile nor `meta.profile` establishes the context or origin of the data ([HDB-1084](https://hl7germany.atlassian.net/browse/HDB-1084)).
* `Added`: [Profiles](profiles.html#abstract-profiles), [CapabilityStatement](capability-statements.html) —
  explanation of why the two profiles are abstract and how conformance is declared. For symptoms, the
  profiles of the HL7 Symptoms IG should be used ([HDB-1079](https://hl7germany.atlassian.net/browse/HDB-1079)).
* `Added`: [Profiles](profiles.html#precoordinated-and-postcoordinated-symptoms), example [mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.html) —
  postcoordination is recommended for symptom Observations, as in the HL7 Symptoms IG, and an
  original precoordinated code is kept. The example now conforms to Symptom Observation of that guide
  ([HDB-1028](https://hl7germany.atlassian.net/browse/HDB-1028)).
* `Added`: [Finding and Analyzing Symptoms](symptom-search.html), example [mii-exa-symptom-chestpain-precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.html) —
  how precoordinated and postcoordinated symptoms are found with the FHIR API and SNOMED CT
  ([HDB-1028](https://hl7germany.atlassian.net/browse/HDB-1028)).
* `Changed`: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) — only the
  search parameters needed to find symptoms in general stay SHALL, all others are now MAY. `body-site` from
  the Meta module is added for Observation (SHOULD), as is `_include` for patient and encounter (SHOULD)
  and for `Condition.evidence.detail` (MAY) ([HDB-1085](https://hl7germany.atlassian.net/browse/HDB-1085)).
* `Changed`: [Profiles](profiles.html) — `Condition.evidence.detail` is authoritative for stating that a
  symptom supports a diagnosis. The optional extension `associatedSymptomOrCondition` may also
  state the reverse, as in the HL7 Symptoms IG, but does not replace that link ([HDB-1094](https://hl7germany.atlassian.net/browse/HDB-1094)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — Must Support now names the data types: `dateTime` and `Period` for
  `effective[x]`; `Quantity`, `CodeableConcept`, `string`, `boolean`, `integer` and `Range` for
  `value[x]`. The other data types stay allowed ([HDB-1087](https://hl7germany.atlassian.net/browse/HDB-1087)).
* `Changed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — `Condition.Status` is optional (`1..1` → `0..1`), like `clinicalStatus` in the
  profile. `Condition.Status` and `Condition.Verifikationsstatus` name the HL7 code systems the
  profile requires ([HDB-1092](https://hl7germany.atlassian.net/browse/HDB-1092)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — Must Support added for `onsetDateTime`, `onsetAge`, and `abatement[x]` with
  `abatementDateTime` and `abatementPeriod` ([HDB-1081](https://hl7germany.atlassian.net/browse/HDB-1081)).
* `Fixed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — the start of `KlinischRelevanterZeitraum.Zeitraum` maps only to `onset[x]` and the
  end only to `abatement[x]`. The end was also mapped to `onsetPeriod.end`, which is the end of the
  period in which the onset lay ([HDB-1081](https://hl7germany.atlassian.net/browse/HDB-1081)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — Must Support added for `note` in both profiles, and for `bodySite` and
  `performer` in the Observation profile ([HDB-1091](https://hl7germany.atlassian.net/browse/HDB-1091)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — Must Support added for `encounter`, as in the Condition profile
  ([HDB-1086](https://hl7germany.atlassian.net/browse/HDB-1086)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — **breaking for derived profiles:** the life-phase extension
  `http://fhir.de/StructureDefinition/lebensphase` moved from `onsetPeriod.start` and
  `onsetPeriod.end` to `onsetRange` and `abatementRange`, with the slice names
  `Lebensphase-Beginn` and `Lebensphase-Ende`, as in the Diagnosis module. The German base profiles
  recommend `Range`, because a life phase is relative to the date of birth. The logical model
  mapping follows. Existing instances stay valid (see [HDB-1075](https://hl7germany.atlassian.net/browse/HDB-1075)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — **breaking:** an ICD-10-GM or Alpha-ID coding in `Condition.code` must carry
  `version` (`0..1` → `1..1`, Must Support). Both code systems are published annually, so a code
  without a version is ambiguous. ICD-10-GM and Alpha-ID codings without `version` become
  invalid. The Diagnosis module has the same requirement ([HDB-1082](https://hl7germany.atlassian.net/browse/HDB-1082)).
* `Fixed`: example [Arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.html) — HPO is coded with the system URL `http://human-phenotype-ontology.org`,
  as in HL7 Terminology ([HDB-1083](https://hl7germany.atlassian.net/browse/HDB-1083)).
* `Fixed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html), [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — typing errors in mapping paths and descriptions corrected, for example
  `Conditon.bodySite`. Both profiles now have a `title`, and the logical model is described as an extension module ([HDB-1097](https://hl7germany.atlassian.net/browse/HDB-1097)).
* `Added`: [Examples](examples.html) — new examples for a measurement with components
  ([blood pressure](Observation-mii-exa-symptom-blood-pressure.html)) and for a symptom as a Condition with `evidence.detail`
  ([recurrent chest pain](Condition-mii-exa-symptom-chestpain-condition.html)). A second phenotype example shows an absent
  HPO phenotype ([pectus excavatum](Observation-mii-exa-symptom-pectus-excavatum-absent.html)). The vitreoretinochoroidopathy Condition now shows
  a life phase. The existing examples are completed with category, encounter, dates, identifier and
  performer where missing, and refer to three new example encounters.
  All examples are labeled as test data (`HTEST`). A [patient journey](guidance.html#patient-journey)
  on the Guidance page explains how they fit together. The example patients are renamed to
  `mii-exa-symptom-patient-1` and `mii-exa-symptom-patient-2` ([HDB-1088](https://hl7germany.atlassian.net/browse/HDB-1088)).

Other changes:

* `Changed`: [Translation Information](translationinfo.html) — English is now the default language of
  the guide, German the translation. Pages without a language path are in English; the German
  pages are under `/de/`.
* `Added`: [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.html), [MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.html) — two profiles for functional assessments classified with the ICF. They are
  derived from the corresponding profiles of the HL7 Symptoms IG 1.0.0. The invariant `mii-fa-1`
  warns when no ICF category with a version is given, and `mii-fa-2` requires `version` on every
  ICF coding ([#32](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/issues/32)).
* `Added`: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) — the two new profiles are listed as supported profiles (MAY).
* `Added`: [Guidance for Implementers](implementer-guidance.html), [Examples](examples.html) — a
  section on functioning and disability (ICF) and examples for the Barthel index and WHODAS 2.0
  ([#32](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/issues/32)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [Profiles](profiles.html) — references to the HL7 Symptoms IG point to
  the published version STU 1 instead of the ballot version. The LOINC code `111551-8`
  (Symptom absent) is no longer described as preliminary.
* `Changed`: [UML Diagrams](uml-diagrams.html) — the class diagram is now generated from the
  PlantUML source `Symptome.puml`. Its content is unchanged.
* `Changed`: [ImplementationGuide](ImplementationGuide-mii-ig-symptom.html) — dependencies `de.medizininformatikinitiative.kerndatensatz.meta`
  2027.0.0-ballot → 2027.0.0, `hl7.fhir.uv.crmi` 2.0.0 → 3.0.0-ballot, `hl7.terminology.r4`
  7.3.0 → 7.5.0 and `hl7.fhir.uv.extensions.r4` 5.3.0 → 5.4.1, aligned with the MII meta module.
  `hl7.fhir.uv.symptoms` 1.0.0 is new.
* `Changed`: [Manifest parameters](Parameters-mii-param-symptom-manifest.html) — SNOMED CT
  expansions use the German Edition `http://snomed.info/sct/11000274103/version/20261115` instead
  of the International Edition of 2025-07-01, as the MII
  [Terminology Version Policy](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy) sets for 2027.
* `Added`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.html), [MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.html), [MII LM Symptom](StructureDefinition-mii-lm-symptom.html), [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) —
  CRMI metadata as in the Base module: CRMI profiles, license, package source, version policy, approval
  date, effective period, topic, contributors, usage and purpose. The conformance rules do not change.
* `Removed`: [ImplementationGuide](ImplementationGuide-mii-ig-symptom.html) — deprecated license
  extension of the Meta module. The license is still given in `ImplementationGuide.license`.
* `Removed`: [Profiles](profiles.html) — outdated statement that the must-support rules of the
  International Patient Summary apply. The MII-wide rules are linked in the menu under Conformance.
* `Removed`: [Logical Models](logical-models.html), [UML Diagrams](uml-diagrams.html) — references
  to ART-DECOR, because the link no longer responds.

**Version 2027.0.0-ballot** — 2026-09-11

Ballot release of the 2027 line. The v2026 cycle ended at the untagged state 2026.0.0-rc.1; its
changes are listed here.

* `Changed`: The implementation guide was migrated from Simplifier to the HL7 IG Publisher and the
  MII KDS module template.
* `Changed`: Dependencies raised for the 2027 ballot line: meta module 2026.0.0 → 2027.0.0-ballot,
  German base profiles 1.5.4 → 1.6.0, `hl7.fhir.eu.base` 0.1.0 → 2.0.0.
* `Changed`: Module canonical URL moved from `.../fhir/ext/modul-symptom` to
  `.../fhir/modul-symptom` (v2026 cycle).
* `Changed`: The profiles `MII_PR_Symptom_Observation` and `MII_PR_Symptom_Condition` are marked
  **abstract**.
* `Changed`: German base profiles raised from 1.4.0 to 1.5.4; `hl7.fhir.eu.base` (EU Core
  BodyStructure) added.
* `Added`: Example `mii-exa-symptom-chestpain`.
* `Removed`: Glasgow Coma Score profile with its value sets and example (kept commented out in the
  FSH sources).

**Version 2024.0.0-ballot** — 2023-11-17

* `Added`: Initial ballot publication of the Symptom/clinical phenotype module (Simplifier package
  `de.medizininformatikinitiative.kerndatensatz.symptom` 2024.0.0-ballot).
