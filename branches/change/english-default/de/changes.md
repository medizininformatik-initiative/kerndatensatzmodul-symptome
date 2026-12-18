# Änderungshistorie - MII IG Symptom v2027.0.0

## Änderungshistorie

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

### Release Notes

**Version 2027.0.0** — 18.12.2026

Finale Version, freigegeben am 08.12.2026.

Änderungen aus der Ballot-Kommentierung zu 2027.0.0-ballot:

* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.md), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md) — die Extension `bodySite` ist nicht mehr auf das Profil BodyStructure EU Core eingeschränkt und erlaubt jede BodyStructure. Instanzen, die zur Ballot-Version konform sind, bleiben konform. Die Abhängigkeit `hl7.fhir.eu.base` entfällt ([HDB-1074](https://hl7germany.atlassian.net/browse/HDB-1074)).
* `Added`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.md), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md) — optionale Slices auf `code.coding` dokumentieren die System-URLs gängiger Codesysteme: `sct`, `icd10-gm`, `alpha-id` und `orphanet` (benannt wie im Modul Diagnose), `hpo` und `meddra` im Condition-Profil, `hpo` im Observation-Profil. Sie enthalten keine Bindings, andere Codesysteme bleiben erlaubt ([HDB-1082](https://hl7germany.atlassian.net/browse/HDB-1082), [HDB-1083](https://hl7germany.atlassian.net/browse/HDB-1083)).
* `Added`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md) — ein optionaler Slice `snomed-ct` auf `bodySite.coding`, benannt wie im Modul Diagnose, dokumentiert die System-URL. Er enthält kein Binding, andere Codesysteme bleiben erlaubt ([HDB-1095](https://hl7germany.atlassian.net/browse/HDB-1095)).
* `Changed`: [Profile](profiles.md#symptom-als-observation-oder-condition), [Startseite](index.md), [Anleitung für Implementierende](implementer-guidance.md), [Anleitung](guidance.md) — eine Regel für Symptome auf Basis des HL7 Symptoms IG 1.0.0 und der FHIR-R4-Spezifikation: Ein Symptom ist eine Observation. Es ist nur dann eine Condition, wenn es längerfristig behandelt oder beobachtet wird oder für eine noch nicht gestellte Diagnose steht. Widersprüchliche Aussagen auf den Seiten und in den Beschreibungen des Condition-Profils und des Logical Model sind korrigiert ([HDB-1080](https://hl7germany.atlassian.net/browse/HDB-1080)).
* `Changed`: [Anleitung für Implementierende](implementer-guidance.md) — Verhältnis zum Modul Diagnose klargestellt: Mit ICD-10-GM kodierte Diagnosen werden nach den Vorgaben des Moduls Diagnose bereitgestellt. Ein neuer Abschnitt erläutert, dass sich Module nicht ausschließen und weder ein Profil noch `meta.profile` Kontext oder Herkunft der Daten festlegt ([HDB-1084](https://hl7germany.atlassian.net/browse/HDB-1084)).
* `Added`: [Profile](profiles.md#abstrakte-profile), [CapabilityStatement](capability-statements.md) — Erläuterung, warum die beiden Profile abstrakt sind und wie Konformität deklariert wird. Für Symptome sollen die Profile des HL7 Symptoms IG verwendet werden ([HDB-1079](https://hl7germany.atlassian.net/browse/HDB-1079)).
* `Added`: [Profile](profiles.md#präkoordinierte-und-postkoordinierte-symptome), Beispiel [mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.md) — für Symptom-Observations wird wie im HL7 Symptoms IG die Postkoordination empfohlen, ein ursprünglicher präkoordinierter Code bleibt erhalten. Das Beispiel ist jetzt konform zur Symptom Observation dieses Leitfadens ([HDB-1028](https://hl7germany.atlassian.net/browse/HDB-1028)).
* `Added`: [Symptome finden und auswerten](symptom-search.md), Beispiel [mii-exa-symptom-chestpain-precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.md) — wie sich präkoordinierte und postkoordinierte Symptome mit der FHIR-API und SNOMED CT finden lassen ([HDB-1028](https://hl7germany.atlassian.net/browse/HDB-1028)).
* `Changed`: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.md) — nur die Suchparameter, die allgemein zum Auffinden von Symptomen benötigt werden, bleiben SHALL, alle anderen sind nun MAY. Neu sind `body-site` aus dem Meta-Modul für Observation (SHOULD) sowie `_include` für Patient und Encounter (SHOULD) und für `Condition.evidence.detail` (MAY) ([HDB-1085](https://hl7germany.atlassian.net/browse/HDB-1085)).
* `Changed`: [Profile](profiles.md) — `Condition.evidence.detail` ist führend für die Aussage, dass ein Symptom eine Diagnose stützt. Die optionale Extension `associatedSymptomOrCondition` kann wie im HL7 Symptoms IG auch die Umkehrung angeben, ersetzt diese Beziehung aber nicht ([HDB-1094](https://hl7germany.atlassian.net/browse/HDB-1094)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.md) — Must Support benennt jetzt die Datentypen: `dateTime` und `Period` für `effective[x]`; `Quantity`, `CodeableConcept`, `string`, `boolean`, `integer` und `Range` für `value[x]`. Die übrigen Datentypen bleiben erlaubt ([HDB-1087](https://hl7germany.atlassian.net/browse/HDB-1087)).
* `Changed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.md) — `Condition.Status` ist optional (`1..1` → `0..1`), wie `clinicalStatus` im Profil. `Condition.Status` und `Condition.Verifikationsstatus` nennen die HL7-Codesysteme, die das Profil verlangt ([HDB-1092](https://hl7germany.atlassian.net/browse/HDB-1092)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md) — Must Support ergänzt für `onsetDateTime`, `onsetAge` sowie `abatement[x]` mit `abatementDateTime` und `abatementPeriod` ([HDB-1081](https://hl7germany.atlassian.net/browse/HDB-1081)).
* `Fixed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.md) — der Beginn von `KlinischRelevanterZeitraum.Zeitraum` ist nur noch auf `onset[x]` gemappt, das Ende nur noch auf `abatement[x]`. Das Ende war auch auf `onsetPeriod.end` gemappt, also auf das Ende des Zeitraums, in dem der Beginn lag ([HDB-1081](https://hl7germany.atlassian.net/browse/HDB-1081)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.md), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md) — Must Support ergänzt für `note` in beiden Profilen sowie für `bodySite` und `performer` im Observation-Profil ([HDB-1091](https://hl7germany.atlassian.net/browse/HDB-1091)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.md) — Must Support ergänzt für `encounter`, wie im Condition-Profil ([HDB-1086](https://hl7germany.atlassian.net/browse/HDB-1086)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md), [MII LM Symptom](StructureDefinition-mii-lm-symptom.md) — **breaking für abgeleitete Profile:** die Extension Lebensphase `http://fhir.de/StructureDefinition/lebensphase` ist von `onsetPeriod.start` und `onsetPeriod.end` nach `onsetRange` und `abatementRange` verschoben, mit den Slice-Namen `Lebensphase-Beginn` und `Lebensphase-Ende`, wie im Modul Diagnose. Die deutschen Basisprofile empfehlen `Range`, da eine Lebensphase relativ zum Geburtsdatum zu verstehen ist. Das Mapping im Logical Model ist angepasst. Bestehende Instanzen bleiben gültig (siehe [HDB-1075](https://hl7germany.atlassian.net/browse/HDB-1075)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md) — **breaking:** eine ICD-10-GM- oder Alpha-ID-Kodierung in `Condition.code` muss `version` tragen (`0..1` → `1..1`, Must Support). Beide Codesysteme erscheinen jährlich, ein Code ohne Version ist daher mehrdeutig. ICD-10-GM- und Alpha-ID-Kodierungen ohne `version` werden ungültig. Das Modul Diagnose stellt dieselbe Anforderung ([HDB-1082](https://hl7germany.atlassian.net/browse/HDB-1082)).
* `Fixed`: Beispiel [Arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.md) — HPO ist mit der System-URL `http://human-phenotype-ontology.org` kodiert, wie in HL7 Terminology ([HDB-1083](https://hl7germany.atlassian.net/browse/HDB-1083)).

Weitere Änderungen:

* `Changed`: [Hinweise zur Übersetzung](translationinfo.md) — Englisch ist jetzt die Standardsprache des Leitfadens, Deutsch die Übersetzung. Seiten ohne Sprachpfad sind englisch, die deutschen Seiten liegen unter `/de/`.
* `Added`: [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.md), [MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.md) — zwei Profile für Assessments der Funktionsfähigkeit, klassifiziert mit der ICF. Sie sind von den entsprechenden Profilen des HL7 Symptoms IG 1.0.0 abgeleitet. Die Invariante `mii-fa-1` warnt, wenn keine ICF-Kategorie mit Version angegeben ist, und `mii-fa-2` verlangt `version` für jede ICF-Kodierung ([#32](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/issues/32)).
* `Added`: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.md) — die beiden neuen Profile sind als unterstützte Profile (MAY) aufgenommen.
* `Added`: [Anleitung für Implementierende](implementer-guidance.md), [Beispiele](examples.md) — Abschnitt zu Funktionsfähigkeit und Behinderung (ICF) sowie Beispiele zu Barthel-Index und WHODAS 2.0 ([#32](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/issues/32)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.md), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.md), [Profile](profiles.md) — Verweise auf das HL7 Symptoms IG zeigen auf die veröffentlichte Version STU 1 statt auf die Ballot-Version. Der LOINC-Code `111551-8` (Symptom absent) ist nicht mehr als vorläufig beschrieben.
* `Changed`: [UML-Diagramme](uml-diagrams.md) — das Klassendiagramm wird jetzt aus der PlantUML-Quelle `Symptome.puml` erzeugt. Der Inhalt ist unverändert.
* `Changed`: [ImplementationGuide](ImplementationGuide-mii-ig-symptom.md) — Abhängigkeiten `de.medizininformatikinitiative.kerndatensatz.meta` 2027.0.0-ballot → 2027.0.0, `hl7.fhir.uv.crmi` 2.0.0 → 3.0.0-ballot, `hl7.terminology.r4` 7.3.0 → 7.5.0 und `hl7.fhir.uv.extensions.r4` 5.3.0 → 5.4.1, abgestimmt mit dem MII-Metamodul. `hl7.fhir.uv.symptoms` 1.0.0 ist neu.
* `Changed`: [Manifest-Parameter](Parameters-mii-param-symptom-manifest.md) — SNOMED-CT-Expansionen verwenden die German Edition `http://snomed.info/sct/11000274103/version/20261115` statt der International Edition vom 01.07.2025, wie es die [Terminology Version Policy](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy) der MII für 2027 vorgibt.

**Version 2027.0.0-ballot** — 11.09.2026

Ballot-Release der Linie 2027. Der v2026-Zyklus endete beim ungetaggten Stand 2026.0.0-rc.1; seine Änderungen sind hier aufgeführt.

* `Changed`: Der Implementierungsleitfaden wurde von Simplifier auf den HL7 IG Publisher und das MII-KDS-Modul-Template migriert.
* `Changed`: Abhängigkeiten für die Ballot-Linie 2027 angehoben: Meta-Modul 2026.0.0 → 2027.0.0-ballot, Deutsche Basisprofile 1.5.4 → 1.6.0, `hl7.fhir.eu.base` 0.1.0 → 2.0.0.
* `Changed`: Kanonische URL des Moduls von `.../fhir/ext/modul-symptom` auf `.../fhir/modul-symptom` umgestellt (v2026-Zyklus).
* `Changed`: Die Profile `MII_PR_Symptom_Observation` und `MII_PR_Symptom_Condition` sind als **abstrakt** markiert.
* `Changed`: Deutsche Basisprofile von 1.4.0 auf 1.5.4 angehoben; `hl7.fhir.eu.base` (EU-Core-BodyStructure) ergänzt.
* `Added`: Beispiel `mii-exa-symptom-chestpain`.
* `Removed`: Glasgow-Coma-Score-Profil samt ValueSets und Beispiel (auskommentiert im FSH-Quelltext erhalten).

**Version 2024.0.0-ballot** — 17.11.2023

* `Added`: Ballot-Erstveröffentlichung des Moduls Symptom/klinischer Phänotyp (Simplifier-Paket `de.medizininformatikinitiative.kerndatensatz.symptom` 2024.0.0-ballot).

