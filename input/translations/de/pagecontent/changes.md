<!-- markdownlint-disable MD041 -->

### Release Notes

**Version 2027.0.0** — 18.12.2026

Finale Version, freigegeben am 18.12.2026.

<!-- Ab 2027.0.0 beginnt jeder Eintrag mit einem Link auf das betroffene Artefakt. -->

Breaking Changes gegenüber 2024.0.0-ballot. Sie wurden mit 2027.0.0-ballot eingeführt, dort aber
nicht als Breaking Change gekennzeichnet oder nicht aufgeführt ([HDB-1096](https://hl7germany.atlassian.net/browse/HDB-1096)).

* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) — **breaking:** Die kanonischen URLs wurden von
  `https://www.medizininformatik-initiative.de/fhir/ext/modul-symptom/…` auf
  `https://www.medizininformatik-initiative.de/fhir/modul-symptom/…` umgestellt. Der letzte Teil der
  URLs ist unverändert, z. B. `StructureDefinition/finding-condition`. *Migration:* Die alten URLs
  überall ersetzen, wo sie verwendet werden, z. B. in `baseDefinition`, `meta.profile`,
  `CapabilityStatement.instantiates` und bei Suchen mit `_profile`. Der klinische Inhalt der Daten
  ändert sich nicht.
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — **breaking:** Beide Profile sind abstrakt. Instanzen können nicht mehr direkt
  gegen sie validiert werden. *Migration:* Die beiden Profile aus `meta.profile` entfernen und
  stattdessen ein konkretes Profil angeben, z. B. eines aus dem HL7 Symptoms IG oder ein davon
  abgeleitetes Profil, siehe [Abstrakte Profile](profiles.html#abstrakte-profile).
* `Changed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — **breaking:** Die kanonische URL wurde von
  `https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/StructureDefinition/LogicalModel/Symptom`
  auf `https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/mii-lm-symptom`
  umgestellt. Vier Elemente wurden umbenannt: `vonAm` und `bis` in
  `Condition.KlinischRelevanterZeitraum.Zeitraum` sowie `Startzeitpunkt` und `Endzeitpunkt` in
  `Observation.Zeitspanne` heißen jetzt `start` und `end`. *Migration:* Mappings anpassen, die auf das
  logische Modell verweisen. FHIR-Daten sind nicht betroffen.

Weitere Änderungen seit 2024.0.0-ballot:

* `Removed`: Glasgow-Coma-Score-Profil mit seinen drei ValueSets. Alle vier hatten den Status `draft`
  und waren nie aktiv. Bestehende Daten bleiben als FHIR-Observations gültig.
* `Added`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — optionale Extension `associatedSymptomOrCondition`.
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — `subject` verlangt nicht mehr das Datentyp-Profil `MII-Reference`.

Änderungen aus der Ballot-Kommentierung zu 2027.0.0-ballot:

* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — die Extension `bodySite` ist nicht mehr auf das Profil
  BodyStructure EU Core eingeschränkt und erlaubt jede BodyStructure. Instanzen, die zur
  Ballot-Version konform sind, bleiben konform. Die Abhängigkeit `hl7.fhir.eu.base` entfällt
  ([HDB-1074](https://hl7germany.atlassian.net/browse/HDB-1074)).
* `Added`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — optionale Slices auf `code.coding` dokumentieren die System-URLs gängiger
  Codesysteme: `sct`, `icd10-gm`, `alpha-id` und `orphanet` (benannt wie im Modul Diagnose), `hpo`
  und `meddra` im Condition-Profil, `hpo` im Observation-Profil. Sie enthalten keine Bindings,
  andere Codesysteme bleiben erlaubt ([HDB-1082](https://hl7germany.atlassian.net/browse/HDB-1082), [HDB-1083](https://hl7germany.atlassian.net/browse/HDB-1083)).
* `Added`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — ein optionaler Slice `snomed-ct` auf `bodySite.coding`, benannt wie im Modul
  Diagnose, dokumentiert die System-URL. Er enthält kein Binding, andere Codesysteme bleiben
  erlaubt ([HDB-1095](https://hl7germany.atlassian.net/browse/HDB-1095)).
* `Changed`: [Profile](profiles.html#symptom-als-observation-oder-condition), [Startseite](index.html), [Anleitung für Implementierende](implementer-guidance.html), [Anleitung](guidance.html) —
  eine Regel für Symptome auf Basis des HL7 Symptoms IG 1.0.0 und der FHIR-R4-Spezifikation: Ein
  Symptom ist eine Observation. Es ist nur dann eine Condition, wenn es längerfristig behandelt oder
  beobachtet wird oder für eine noch nicht gestellte Diagnose steht. Widersprüchliche Aussagen auf
  den Seiten und in den Beschreibungen des Condition-Profils und des Logical Model sind korrigiert
  ([HDB-1080](https://hl7germany.atlassian.net/browse/HDB-1080)).
* `Changed`: [Anleitung für Implementierende](implementer-guidance.html) — Verhältnis zum Modul
  Diagnose klargestellt: Mit ICD-10-GM kodierte Diagnosen werden nach den Vorgaben des Moduls
  Diagnose bereitgestellt. Ein neuer Abschnitt erläutert, dass sich Module nicht ausschließen und weder ein
  Profil noch `meta.profile` Kontext oder Herkunft der Daten festlegt ([HDB-1084](https://hl7germany.atlassian.net/browse/HDB-1084)).
* `Added`: [Profile](profiles.html#abstrakte-profile), [CapabilityStatement](capability-statements.html) —
  Erläuterung, warum die beiden Profile abstrakt sind und wie Konformität deklariert wird. Für
  Symptome sollen die Profile des HL7 Symptoms IG verwendet werden ([HDB-1079](https://hl7germany.atlassian.net/browse/HDB-1079)).
* `Added`: [Profile](profiles.html#präkoordinierte-und-postkoordinierte-symptome), Beispiel [mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.html) —
  für Symptom-Observations wird wie im HL7 Symptoms IG die Postkoordination empfohlen, ein
  ursprünglicher präkoordinierter Code bleibt erhalten. Das Beispiel ist jetzt konform zur Symptom
  Observation dieses Leitfadens ([HDB-1028](https://hl7germany.atlassian.net/browse/HDB-1028)).
* `Added`: [Symptome finden und auswerten](symptom-search.html), Beispiel [mii-exa-symptom-chestpain-precoordinated](Observation-mii-exa-symptom-chestpain-precoordinated.html) —
  wie sich präkoordinierte und postkoordinierte Symptome mit der FHIR-API und SNOMED CT finden lassen
  ([HDB-1028](https://hl7germany.atlassian.net/browse/HDB-1028)).
* `Changed`: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) — nur die
  Suchparameter, die allgemein zum Auffinden von Symptomen benötigt werden, bleiben SHALL, alle anderen sind nun
  MAY. Neu sind `body-site` aus dem Meta-Modul für Observation (SHOULD) sowie `_include` für Patient und
  Encounter (SHOULD) und für `Condition.evidence.detail` (MAY) ([HDB-1085](https://hl7germany.atlassian.net/browse/HDB-1085)).
* `Changed`: [Profile](profiles.html) — `Condition.evidence.detail` ist führend für die Aussage, dass ein
  Symptom eine Diagnose stützt. Die optionale Extension `associatedSymptomOrCondition` kann wie im
  HL7 Symptoms IG auch die Umkehrung angeben, ersetzt diese Beziehung aber nicht ([HDB-1094](https://hl7germany.atlassian.net/browse/HDB-1094)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — Must Support benennt jetzt die Datentypen: `dateTime` und `Period` für
  `effective[x]`; `Quantity`, `CodeableConcept`, `string`, `boolean`, `integer` und `Range` für
  `value[x]`. Die übrigen Datentypen bleiben erlaubt ([HDB-1087](https://hl7germany.atlassian.net/browse/HDB-1087)).
* `Changed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — `Condition.Status` ist optional (`1..1` → `0..1`), wie `clinicalStatus` im
  Profil. `Condition.Status` und `Condition.Verifikationsstatus` nennen die HL7-Codesysteme, die
  das Profil verlangt ([HDB-1092](https://hl7germany.atlassian.net/browse/HDB-1092)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — Must Support ergänzt für `onsetDateTime`, `onsetAge` sowie `abatement[x]` mit
  `abatementDateTime` und `abatementPeriod` ([HDB-1081](https://hl7germany.atlassian.net/browse/HDB-1081)).
* `Fixed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — der Beginn von `KlinischRelevanterZeitraum.Zeitraum` ist nur noch auf `onset[x]`
  gemappt, das Ende nur noch auf `abatement[x]`. Das Ende war auch auf `onsetPeriod.end` gemappt,
  also auf das Ende des Zeitraums, in dem der Beginn lag ([HDB-1081](https://hl7germany.atlassian.net/browse/HDB-1081)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — Must Support ergänzt für `note` in beiden Profilen sowie für `bodySite`
  und `performer` im Observation-Profil ([HDB-1091](https://hl7germany.atlassian.net/browse/HDB-1091)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html) — Must Support ergänzt für `encounter`, wie im Condition-Profil
  ([HDB-1086](https://hl7germany.atlassian.net/browse/HDB-1086)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [MII LM Symptom](StructureDefinition-mii-lm-symptom.html) — **breaking für abgeleitete Profile:** die Extension Lebensphase
  `http://fhir.de/StructureDefinition/lebensphase` ist von `onsetPeriod.start` und
  `onsetPeriod.end` nach `onsetRange` und `abatementRange` verschoben, mit den Slice-Namen
  `Lebensphase-Beginn` und `Lebensphase-Ende`, wie im Modul Diagnose. Die deutschen Basisprofile
  empfehlen `Range`, da eine Lebensphase relativ zum Geburtsdatum zu verstehen ist. Das Mapping
  im Logical Model ist angepasst. Bestehende Instanzen bleiben gültig (siehe [HDB-1075](https://hl7germany.atlassian.net/browse/HDB-1075)).
* `Changed`: [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — **breaking:** eine ICD-10-GM- oder Alpha-ID-Kodierung in `Condition.code` muss
  `version` tragen (`0..1` → `1..1`, Must Support). Beide Codesysteme erscheinen jährlich, ein
  Code ohne Version ist daher mehrdeutig. ICD-10-GM- und Alpha-ID-Kodierungen ohne `version`
  werden ungültig. Das Modul Diagnose stellt dieselbe Anforderung ([HDB-1082](https://hl7germany.atlassian.net/browse/HDB-1082)).
* `Fixed`: Beispiel [Arachnodactyly](Observation-mii-exa-symptom-arachnodactyly.html) — HPO ist mit der System-URL `http://human-phenotype-ontology.org`
  kodiert, wie in HL7 Terminology ([HDB-1083](https://hl7germany.atlassian.net/browse/HDB-1083)).
* `Fixed`: [MII LM Symptom](StructureDefinition-mii-lm-symptom.html), [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html) — Tippfehler in Mapping-Pfaden und Beschreibungen korrigiert, z. B.
  `Conditon.bodySite`. Beide Profile haben jetzt einen `title`, und das logische Modell ist als Erweiterungsmodul beschrieben ([HDB-1097](https://hl7germany.atlassian.net/browse/HDB-1097)).
* `Added`: [Beispiele](examples.html) — neue Beispiele für eine Messung mit Komponenten
  ([Blutdruck](Observation-mii-exa-symptom-blood-pressure.html)) und für ein Symptom als Condition mit `evidence.detail`
  ([wiederkehrender Brustschmerz](Condition-mii-exa-symptom-chestpain-condition.html)). Ein zweites Phänotyp-Beispiel zeigt einen
  abwesenden HPO-Phänotyp ([Trichterbrust](Observation-mii-exa-symptom-pectus-excavatum-absent.html)). Die Condition zur Vitreoretinochoroidopathie
  zeigt jetzt eine Lebensphase. Die bestehenden Beispiele sind um fehlende Angaben zu Kategorie, Kontakt, Datum,
  Identifier und Performer ergänzt und verweisen auf drei neue Beispiel-Kontakte.
  Alle Beispiele sind als Testdaten gekennzeichnet (`HTEST`). Ein [Patientenverlauf](guidance.html#patientenverlauf)
  auf der Seite Anleitung erklärt, wie sie zusammenhängen. Die Beispiel-Patienten heißen
  jetzt `mii-exa-symptom-patient-1` und `mii-exa-symptom-patient-2` ([HDB-1088](https://hl7germany.atlassian.net/browse/HDB-1088)).

Weitere Änderungen:

* `Changed`: [Hinweise zur Übersetzung](translationinfo.html) — Englisch ist jetzt die
  Standardsprache des Leitfadens, Deutsch die Übersetzung. Seiten ohne Sprachpfad sind
  englisch, die deutschen Seiten liegen unter `/de/`.
* `Added`: [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.html), [MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.html) — zwei Profile für Assessments der Funktionsfähigkeit, klassifiziert mit
  der ICF. Sie sind von den entsprechenden Profilen des HL7 Symptoms IG 1.0.0 abgeleitet. Die
  Invariante `mii-fa-1` warnt, wenn keine ICF-Kategorie mit Version angegeben ist, und `mii-fa-2` verlangt `version`
  für jede ICF-Kodierung ([#32](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/issues/32)).
* `Added`: [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) — die beiden neuen Profile sind als unterstützte Profile (MAY) aufgenommen.
* `Added`: [Anleitung für Implementierende](implementer-guidance.html), [Beispiele](examples.html) —
  Abschnitt zu Funktionsfähigkeit und Behinderung (ICF) sowie Beispiele zu Barthel-Index und
  WHODAS 2.0 ([#32](https://github.com/medizininformatik-initiative/kerndatensatzmodul-symptome/issues/32)).
* `Changed`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [Profile](profiles.html) — Verweise auf das HL7 Symptoms IG zeigen auf
  die veröffentlichte Version STU 1 statt auf die Ballot-Version. Der LOINC-Code `111551-8`
  (Symptom absent) ist nicht mehr als vorläufig beschrieben.
* `Changed`: [UML-Diagramme](uml-diagrams.html) — das Klassendiagramm wird jetzt aus der
  PlantUML-Quelle `Symptome.puml` erzeugt. Der Inhalt ist unverändert.
* `Changed`: [ImplementationGuide](ImplementationGuide-mii-ig-symptom.html) — Abhängigkeiten `de.medizininformatikinitiative.kerndatensatz.meta`
  2027.0.0-ballot → 2027.0.0, `hl7.fhir.uv.crmi` 2.0.0 → 3.0.0-ballot, `hl7.terminology.r4`
  7.3.0 → 7.5.0 und `hl7.fhir.uv.extensions.r4` 5.3.0 → 5.4.1, abgestimmt mit dem
  MII-Metamodul. `hl7.fhir.uv.symptoms` 1.0.0 ist neu.
* `Changed`: [Manifest-Parameter](Parameters-mii-param-symptom-manifest.html) —
  SNOMED-CT-Expansionen verwenden die German Edition
  `http://snomed.info/sct/11000274103/version/20261115` statt der International Edition vom
  01.07.2025, wie es die [Terminology Version Policy](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy) der MII für 2027 vorgibt.
* `Added`: [MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html), [MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html), [MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.html), [MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.html), [MII LM Symptom](StructureDefinition-mii-lm-symptom.html), [MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html) —
  CRMI-Metadaten wie im Basismodul: CRMI-Profile, Lizenz, Paketquelle, Versionierungsrichtlinie,
  Freigabedatum, Gültigkeitszeitraum, Thema, Mitwirkende, Verwendung und Zweck. Die
  Konformitätsregeln ändern sich nicht.
* `Removed`: [ImplementationGuide](ImplementationGuide-mii-ig-symptom.html) — veraltete
  Lizenz-Extension des Metamoduls. Die Lizenz steht weiterhin in `ImplementationGuide.license`.
* `Removed`: [Profile](profiles.html) — veraltete Aussage, dass die Must-Support-Regeln der
  International Patient Summary gelten. Die MII-weiten Regeln sind im Menü unter Konformität verlinkt.
* `Removed`: [Logische Modelle](logical-models.html), [UML-Diagramme](uml-diagrams.html) — Verweise
  auf ART-DECOR, weil der Link nicht mehr antwortet.

**Version 2027.0.0-ballot** — 11.09.2026

Ballot-Release der Linie 2027. Der v2026-Zyklus endete beim ungetaggten Stand 2026.0.0-rc.1;
seine Änderungen sind hier aufgeführt.

* `Changed`: Der Implementierungsleitfaden wurde von Simplifier auf den HL7 IG Publisher und das
  MII-KDS-Modul-Template migriert.
* `Changed`: Abhängigkeiten für die Ballot-Linie 2027 angehoben: Meta-Modul 2026.0.0 →
  2027.0.0-ballot, Deutsche Basisprofile 1.5.4 → 1.6.0, `hl7.fhir.eu.base` 0.1.0 → 2.0.0.
* `Changed`: Kanonische URL des Moduls von `.../fhir/ext/modul-symptom` auf
  `.../fhir/modul-symptom` umgestellt (v2026-Zyklus).
* `Changed`: Die Profile `MII_PR_Symptom_Observation` und `MII_PR_Symptom_Condition` sind als
  **abstrakt** markiert.
* `Changed`: Deutsche Basisprofile von 1.4.0 auf 1.5.4 angehoben; `hl7.fhir.eu.base`
  (EU-Core-BodyStructure) ergänzt.
* `Added`: Beispiel `mii-exa-symptom-chestpain`.
* `Removed`: Glasgow-Coma-Score-Profil samt ValueSets und Beispiel (auskommentiert im
  FSH-Quelltext erhalten).

**Version 2024.0.0-ballot** — 17.11.2023

* `Added`: Ballot-Erstveröffentlichung des Moduls Symptom/klinischer Phänotyp (Simplifier-Paket
  `de.medizininformatikinitiative.kerndatensatz.symptom` 2024.0.0-ballot).
