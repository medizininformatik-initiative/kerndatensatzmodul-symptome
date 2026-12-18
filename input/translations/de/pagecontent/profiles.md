<!-- markdownlint-disable MD041 -->

### FHIR-Profile

Die Arbeiten der Kerndatensatzspezifikationen basieren, wo möglich, auf
internationalen Standards und Terminologien. Insbesondere sei hier die
[International Patient Summary](http://hl7.org/fhir/uv/ips/history.html)
hervorgehoben. Eine Anpassung an die allgemeinen Gegebenheiten des deutschen
Gesundheitswesens erfolgt durch die Verwendung der
[Deutschen Basisprofile](https://ig.fhir.de/basisprofile-de/1.6.0/Home.html)
von HL7 Deutschland.

Alle Elemente des Kerndatensatzes, angepasst an die Details und Anforderungen
für die Use Cases der Medizininformatik-Initiative, werden nachfolgend in Form
von FHIR StructureDefinitions beschrieben. Die Notwendigkeit der Anpassung der
FHIR-Profile wird in textueller Form unterhalb der jeweiligen Profile
erläutert.

<div class="ig-highlight ig-highlight-orange">
<h4>Verpflichtende / must-support Elemente</h4>
<p>Für verpflichtende oder als must-support markierte Elemente sei an dieser
Stelle auf die entsprechenden
<a href="https://hl7.org/fhir/uv/ips/design.html#must-support">Regeln der IPS</a>
verwiesen, die auch für diesen ImplementationGuide gelten.</p>
</div>

> Die Profile dieses
> Moduls:
> **[MII PR Symptom Observation](StructureDefinition-mii-pr-symptom-observation.html)**
> — abstraktes Profil für Beobachtungen (Symptome, Messungen, Phänotypen) ·
> **[MII PR Symptom Condition](StructureDefinition-mii-pr-symptom-condition.html)**
> — abstraktes Profil für klinische Zustände, Probleme und Diagnosen ·
> **[MII PR Symptom Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.html)**
> — Gruppierung der Ergebnisse eines Funktionsassessments ·
> **[MII PR Symptom Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.html)**
> — einzelnes Ergebnis eines Funktionsassessments.
{: .ig-highlight .ig-highlight-blue}

### Abstrakte Profile

Die Profile MII PR Symptom Observation und MII PR Symptom Condition sind bewusst
abstrakt. Sie legen eine gemeinsame Grundlage für Symptome, Messungen,
Phänotypen und klinische Zustände fest. Für spezifischere Profile gab es im Modul
bisher nicht genügend Diskussion.

- **Symptome**: Es SOLLEN die Profile
  [Symptom Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomObservation.html)
  und
  [Symptom Absent Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomAbsentObservation.html)
  des HL7 Symptoms IG verwendet werden. Dieser Leitfaden gilt international
  (Universal Realm), und seine Profile sind mit MII PR Symptom Observation
  vereinbar.
- **Andere Anwendungsfälle**: Andere Module oder Projekte leiten konkrete Profile
  von den abstrakten Profilen ab.

Konformität wird gegen diese konkreten Profile deklariert und validiert.

### Beziehung zwischen Observation und Condition

**Hinweis**: Der Inhalt dieses Abschnitts basiert auf dem
[HL7 FHIR Symptoms Implementation Guide](https://hl7.org/fhir/uv/symptoms/STU1/en/diagnosis.html).
Er ist als STU 1 (Version 1.0.0) veröffentlicht und dient als Vorlage für
diesen Leitfaden.

#### Beziehung zwischen Symptomen und Diagnosen

In der klinischen Dokumentation stellen Symptome den subjektiven Nachweis eines
Gesundheitszustands dar, der typischerweise vom Patienten erlebt und berichtet
wird (z.B. "Müdigkeit", "Brustschmerzen", "Übelkeit"). Diagnosen hingegen
stellen die klinische Interpretation oder Bestimmung einer zugrunde liegenden
Erkrankung dar, die ein oder mehrere Symptome oder Befunde erklärt (z.B.
"Pneumonie", "Myokardinfarkt", "Anämie").

Innerhalb von FHIR werden diese beiden Arten von Informationen durch
unterschiedliche, aber sich ergänzende Ressourcen repräsentiert:

| Klinisches Konzept | FHIR-Ressource | Terminologien | Beschreibung |
|---------------------|----------------|---------------|--------------|
| Symptom | Observation | SNOMED CT, LOINC | Erfasst das Vorhandensein, die Abwesenheit, den Schweregrad oder die Eigenschaften eines Symptoms, wie es vom Patienten berichtet oder von einem Kliniker beobachtet wird. |
| Diagnose | Condition | SNOMED CT, ICD-10, ICD-11 | Repräsentiert die diagnostische Schlussfolgerung oder Krankheitsidentifikation des Klinikers, die ein oder mehrere Symptome und Befunde erklärt. |

Beide Ressourcentypen können innerhalb einer Patientenakte koexistieren und
sind häufig verknüpft, um klinisches Reasoning, Qualitätsmessung und
Anwendungsfälle für klinische Entscheidungsunterstützung zu unterstützen.

#### Symptom als Observation oder Condition

Wie im Symptoms IG SOLL ein Symptom als **Observation** abgebildet werden,
unabhängig davon, ob es von Patient:innen berichtet oder von medizinischem
Fachpersonal beobachtet wird. Die FHIR-Spezifikation beschreibt, wann ein
Symptom stattdessen als **Condition** abgebildet wird
([Condition, Boundaries and Relationships](https://hl7.org/fhir/R4/condition.html#bnr),
englisches Original):

> Use the Observation resource when a symptom is resolved without long term
> management, tracking, or when a symptom contributes to the establishment of a
> condition.
>
> Use Condition when a symptom requires long term management, tracking, or is
> used as a proxy for a diagnosis or problem that is not yet determined.

| Situation | Ressource | Beispiel |
|-----------|-----------|----------|
| Das Symptom klingt ohne längerfristige Behandlung oder Beobachtung ab | Observation | Kopfschmerzen an einem Tag |
| Das Symptom trägt zu einer Diagnose bei | Observation | Kopfschmerzen, die zur Diagnose Meningitis (Condition) führen |
| Das Symptom erfordert längerfristige Behandlung oder Beobachtung | Condition | Anhaltende Kopfschmerzen in Behandlung |
| Das Symptom steht stellvertretend für eine noch nicht gestellte Diagnose | Condition | Anhaltendes Fieber unklarer Ursache |

Wer das Symptom angibt, entscheidet nicht über die Ressource.

#### Präkoordinierte und postkoordinierte Symptome

Ein präkoordinierter Code fasst mehrere Angaben zusammen, z. B. enthält
„Brustschmerz“ das Symptom und die Körperstelle. Für Symptom-Observations folgt
dieser Leitfaden dem Symptoms IG, das die **Postkoordination** empfiehlt und eine
[Tabelle mit weiteren Beispielen](https://hl7.org/fhir/uv/symptoms/STU1/en/index.html#from-pre-coordinated-to-post-coordinated-best-practices-for-symptom-data-exchange)
enthält:

- Das Symptom SOLL in `valueCodeableConcept` stehen, Einzelheiten in eigenen
  Elementen: die Körperstelle in `bodySite`, weitere wie der Schweregrad in
  `component`.
- Wurde das Symptom ursprünglich mit einem präkoordinierten Code oder als Text
  dokumentiert, MUSS diese Angabe erhalten bleiben
  ([Symptoms Sending](https://hl7.org/fhir/uv/symptoms/STU1/en/exchange.html#symptoms-sending)):
  als zusätzliches `Coding` mit `userSelected = true` oder in
  `valueCodeableConcept.text`.

Beispiele mit SNOMED CT:

| Präkoordinierter Code | `valueCodeableConcept` | `bodySite` |
|-----------------------|------------------------|------------|
| `29857009` Chest pain | `22253000` Pain | `51185008` Thoracic structure |
| `25064002` Headache | `22253000` Pain | `69536005` Head structure |
| `10601006` Pain in lower limb | `22253000` Pain | `61685007` Lower limb structure |

Die Instanz
[mii-exa-symptom-chestpain](Observation-mii-exa-symptom-chestpain.html) zeigt die
erste Zeile vollständig. Die Seite
[Symptome finden und auswerten](symptom-search.html) vergleicht sie mit der
präkoordinierten Variante und beschreibt, wie sich beide finden lassen.

#### Verknüpfung von Symptomen und Diagnosen in FHIR

FHIR bietet mehrere Mechanismen zur Herstellung von Beziehungen zwischen
Observations, die Symptome repräsentieren, und Conditions, die Diagnosen
repräsentieren.

##### Condition.evidence.detail

Der primäre Mechanismus zur Verknüpfung einer Condition mit unterstützenden
Nachweisen ist das Element `Condition.evidence.detail`. Dies ermöglicht es
einer Condition, auf eine oder mehrere Observations (Symptome, Testergebnisse
oder andere Befunde) zu verweisen, die zur diagnostischen Schlussfolgerung
beigetragen haben. Dieses Element ist führend: Stützt ein Symptom eine Diagnose,
MUSS die Beziehung hier abgebildet werden.

##### Observation Extension: associatedSymptomOrCondition

Die optionale Extension `associatedSymptomOrCondition` verknüpft ein Symptom mit
anderen, gemeinsam auftretenden Symptomen oder mit einer bekannten oder
vermuteten Condition, auf die es sich bezieht. Sie kann auch die Umkehrung von
`Condition.evidence.detail` angeben, ersetzt diese Beziehung aber nicht und DARF
ihr NICHT widersprechen. Der Slice entspricht der
[Symptom Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomObservation.html)
des HL7 Symptoms IG.

#### Konzeptionelles Modell

```
Patientenerlebnis → Symptom (Observation) → Klinische Interpretation → Diagnose (Condition)
```

- **Symptome (Observations)** liefern die evidenzbasierte Grundlage für das
  diagnostische Reasoning.
- **Diagnosen (Conditions)** repräsentieren die resultierende klinische
  Interpretation und verweisen häufig auf die Observations, die sie
  unterstützen.

#### Implementierungshinweise

- **Nachvollziehbarkeit**: Verwenden Sie `Condition.evidence.detail`, um eine
  nachvollziehbare, computergestützte Verknüpfung zwischen diagnostischen
  Schlussfolgerungen und ihren unterstützenden Befunden aufrechtzuerhalten.
- **Symptom-Clustering**: Mehrere Symptom-Observations können mittels
  `Observation.hasMember` gruppiert werden, oder gemeinsam über einen
  `Questionnaire`/`QuestionnaireResponse` oder ein Observation-Panel erfasst
  werden.
- **Zeitlicher Kontext**: Fügen Sie `effective[x]`-Elemente bei Observations
  und Conditions hinzu, um Zeitpunkt und Reihenfolge korrekt widerzuspiegeln.
- **Provenienz & Sicherheit**: Erfassen Sie die Provenienz (wer hat das Symptom
  dokumentiert) und den Sicherheits-/Verifizierungsstatus der Condition (z.B.
  `Condition.verificationStatus`), um zu verdeutlichen, ob eine Diagnose
  vorläufig, bestätigt oder widerlegt ist.
- **Terminologie-Ausrichtung**: Bevorzugen Sie SNOMED CT für klinische
  Konzepte (Symptome und Conditions), um semantische Verknüpfungen zu
  ermöglichen. Verwenden Sie LOINC für strukturierte Instrumente oder vom
  Patienten berichtete Messungen, wo dies angemessen ist. Verwenden Sie
  ICD-10/ICD-11 für Abrechnungs-/Klassifizierungszwecke, während klinische
  Codes für die Interoperabilität erhalten bleiben.
- **Multiplizität**: Eine einzelne Observation (Symptom) kann mehrere
  Conditions bekräftigen; ebenso kann eine einzelne Condition durch mehrere
  Observations gestützt werden.

#### Zusammenfassung

| Aspekt | Symptom | Diagnose |
|--------|---------|----------|
| Klinische Natur | Erlebte oder beobachtete Manifestation | Zugrunde liegende Ursache oder Interpretation |
| Primäre FHIR-Ressource | Observation | Condition |
| Beziehungselement | Observation.extension:associatedSymptomOrCondition (optional) | Condition.evidence.detail |
| Typische Codes | SNOMED CT (z.B. Schmerz in der Brust), LOINC (z.B. Schweregrad der Übelkeit) | SNOMED CT, ICD-10 (z.B. Pneumonie, Migräne) |
| Beispielhafte Beziehung | Symptom tritt gemeinsam mit anderen Symptomen auf oder bezieht sich auf eine Condition | Condition verweist auf mehrere unterstützende Observations |

#### Best Practice

Verwenden Sie `Condition.evidence.detail`, um Conditions mit den Observations
(Symptomen) zu verknüpfen, die sie unterstützen. Optional kann
`Observation.extension:associatedSymptomOrCondition` zusätzlich die umgekehrte
Beziehung angeben. Führend bleibt `evidence.detail`. Stellen Sie eine konsistente Kodierung,
Provenienz und zeitliche Ausrichtung sicher, um computergestütztes Reasoning
und Interoperabilität zu unterstützen.
