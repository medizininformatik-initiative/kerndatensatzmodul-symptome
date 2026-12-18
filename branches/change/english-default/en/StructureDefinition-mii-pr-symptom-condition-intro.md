Clinical states, problems, diagnoses or other events and situations.
Conditions can be documented by health professionals as descriptions of
diseases. A symptom is represented as a Condition only if it requires
long-term management or tracking or stands in for a diagnosis that is not yet
determined, otherwise as an Observation, see
[Symptom as Observation or Condition](profiles.html#symptom-as-observation-or-condition).

<div class="ig-highlight ig-highlight-orange">
<h3>Abstract profile</h3>
<p>This StructureDefinition is marked abstract and cannot be instantiated
directly. It serves exclusively as the basis for concrete profiles deriving
from it. Instances must always use a concrete sub-type.</p>
</div>

**Diagnostic certainty**

The presence or absence of a clinical state or a diagnosis can be recorded
via the elements `Condition.clinicalStatus` and
`Condition.verificationStatus`.

The following combinations of `clinicalStatus` and `verificationStatus` are
necessary to equivalently represent the four values of diagnostic certainty:

- A (excluded) => clinicalStatus = empty, verificationStatus="refuted"
- G (confirmed diagnosis) => clinicalStatus = "active", verificationStatus="confirmed"
- V (suspected / to rule out) => clinicalStatus = "active", verificationStatus="provisional" or "differential"
- Z (status post) => clinicalStatus = "resolved", verificationStatus="confirmed"

See also diagnostic certainty in the
[FHIR base profiles](https://ig.fhir.de/basisprofile-de/1.6.0/ig-markdown-Ressourcen-DiagnosenCondition.html)
and in the [MII Diagnosis module](https://medizininformatik-initiative.github.io/kerndatensatz-basis/2027.0.0).

### Must-support elements

<table class="grid">
<thead><tr><th>Feldname</th><th>Kurzbeschreibung</th><th>Hinweise</th></tr></thead>
<tbody>
<tr><td><code>Condition.extension:assertedDate</code></td><td></td><td></td></tr>
<tr><td><code>Condition.identifier</code></td><td></td><td></td></tr>
<tr><td><code>Condition.clinicalStatus</code></td><td></td><td></td></tr>
<tr><td><code>Condition.verificationStatus</code></td><td></td><td></td></tr>
<tr><td><code>Condition.category</code></td><td></td><td></td></tr>
<tr><td><code>Condition.severity</code></td><td></td><td></td></tr>
<tr><td><code>Condition.code</code></td><td></td><td></td></tr>
<tr><td><code>Condition.code.coding:icd10-gm.version</code></td><td></td><td></td></tr>
<tr><td><code>Condition.code.coding:alpha-id.version</code></td><td></td><td></td></tr>
<tr><td><code>Condition.bodySite</code></td><td></td><td></td></tr>
<tr><td><code>Condition.subject</code></td><td></td><td></td></tr>
<tr><td><code>Condition.encounter</code></td><td></td><td></td></tr>
<tr><td><code>Condition.onset[x]</code></td><td></td><td></td></tr>
<tr><td><code>Condition.onset[x]:onsetDateTime</code></td><td></td><td></td></tr>
<tr><td><code>Condition.onset[x]:onsetAge</code></td><td></td><td></td></tr>
<tr><td><code>Condition.onset[x]:onsetPeriod</code></td><td></td><td></td></tr>
<tr><td><code>Condition.onset[x]:onsetRange</code></td><td></td><td></td></tr>
<tr><td><code>Condition.onset[x]:onsetRange.extension:Lebensphase-Beginn</code></td><td></td><td></td></tr>
<tr><td><code>Condition.abatement[x]</code></td><td></td><td></td></tr>
<tr><td><code>Condition.abatement[x]:abatementDateTime</code></td><td></td><td></td></tr>
<tr><td><code>Condition.abatement[x]:abatementPeriod</code></td><td></td><td></td></tr>
<tr><td><code>Condition.abatement[x]:abatementRange</code></td><td></td><td></td></tr>
<tr><td><code>Condition.abatement[x]:abatementRange.extension:Lebensphase-Ende</code></td><td></td><td></td></tr>
<tr><td><code>Condition.recordedDate</code></td><td></td><td></td></tr>
<tr><td><code>Condition.note</code></td><td></td><td></td></tr>
<tr><td><code>Condition.stage</code></td><td></td><td></td></tr>
<tr><td><code>Condition.stage.summary</code></td><td></td><td></td></tr>
<tr><td><code>Condition.stage.assessment</code></td><td></td><td></td></tr>
<tr><td><code>Condition.stage.type</code></td><td></td><td></td></tr>
<tr><td><code>Condition.evidence</code></td><td></td><td></td></tr>
<tr><td><code>Condition.evidence.code</code></td><td></td><td></td></tr>
<tr><td><code>Condition.evidence.detail</code></td><td></td><td></td></tr>
</tbody>
</table>

### Mapping to the Logical Model

<table class="grid">
<thead><tr><th>FHIR</th><th>Datensatz</th><th>Erklärung</th></tr></thead>
<tbody>
<tr><td><code>Condition</code></td><td>mii-lm-symptom.Condition</td><td>Im Sinne einer FHIR Condition: klinische Zustände, Probleme, Diagnosen oder andere Ereignisse und Situationen. Conditions können als Beschreibung von Krankheiten von Health Professionals dokumentiert sein. Ein Symptom wird nur dann als Condition abgebildet, wenn es längerfristig behandelt oder beobachtet wird oder für eine noch nicht gestellte Diagnose steht, sonst als Observation.</td></tr>
<tr><td><code>Condition.code</code></td><td>mii-lm-symptom.Condition.Code</td><td>Code für ein Symptom, Phänomen, Erkrankung, Disposition: SNOMED CT (Findings), ICD-10, OrphaCodes, HPO, MedDRA</td></tr>
<tr><td><code>Condition.identifier</code></td><td>mii-lm-symptom.Condition.Identifikator</td><td>Externer Identifikator für die Condition</td></tr>
<tr><td><code>Condition.code.coding.display</code></td><td>mii-lm-symptom.Condition.Bezeichnung</td><td>Natürlichsprachige Bezeichnung für ein Symptom, Diagnose, Erkrankung, Phänotyp, Disposition</td></tr>
<tr><td><code>Condition.code.text</code></td><td>mii-lm-symptom.Condition.Beschreibung</td><td>Natürlichsprachige Beschreibung für ein Symptom, eine Erkrankung, eine Diagnose oder eine Disposition.</td></tr>
<tr><td><code>Condition.category</code></td><td>mii-lm-symptom.Condition.Kategorie</td><td>Kategorien der Condition (z.B. problem-list-item | encounter-diagnosis)</td></tr>
<tr><td><code>Conditon.bodySite</code></td><td>mii-lm-symptom.Condition.Lokalisation</td><td>Lokalisation eines Symptoms etc. Körperstellen (Lokalisationen) werden SNOMED CT kodiert.</td></tr>
<tr><td><code>Condition.onset[x]</code>, <code>Condition.abatement[x]</code></td><td>mii-lm-symptom.Condition.KlinischRelevanterZeitraum</td><td>Zeitspanne des Vorhandenseins des Symptoms, der Erkrankung, der Diagnose, der Disposition, des Phänotyps</td></tr>
<tr><td><code>Condition.onset[x]</code>, <code>Condition.abatement[x]</code></td><td>mii-lm-symptom.Condition.KlinischRelevanterZeitraum.Zeitraum</td><td>Klinisch relevanter Zeitraum als Zeitintervall mit von/am und bis.</td></tr>
<tr><td><code>Condition.onset[x]</code></td><td>mii-lm-symptom.Condition.KlinischRelevanterZeitraum.Zeitraum.start</td><td>Startzeitpunkt: Zeitpunkt des Beginns des Symptoms, der Erkrankung, der Diagnose, der Disposition, des Phänotyps</td></tr>
<tr><td><code>Condition.abatement[x]</code></td><td>mii-lm-symptom.Condition.KlinischRelevanterZeitraum.Zeitraum.end</td><td>Endzeitpunkt: Zeitpunkt des Verschwindens des Symptoms, der Erkrankung, der Diagnose, der Disposition, des Phänotyps</td></tr>
<tr><td><code>Condition.onsetRange.extension.where(url='http://fhir.de/StructureDefinition/lebensphase')</code>, <code>Condition.abatementRange.extension.where(url='http://fhir.de/StructureDefinition/lebensphase')</code></td><td>mii-lm-symptom.Condition.KlinischRelevanterZeitraum.Lebensphase</td><td>Ist kein genauerer Zeitpunkt oder Zeitraum bekannt, kann stattdessen die Lebensphase angegeben werden, in der eine Krankheit begann oder endete. Hiermit lässt sich beispielsweise angeben, dass eine Person eine Krankheit bereits als Säugling gehabt hat.</td></tr>
<tr><td><code>Condition.onsetRange.extension.where(url='http://fhir.de/StructureDefinition/lebensphase').valueCodeableConcept</code></td><td>mii-lm-symptom.Condition.KlinischRelevanterZeitraum.Lebensphase.von</td><td>Lebensphase Start</td></tr>
<tr><td><code>Condition.abatementRange.extension.where(url='http://fhir.de/StructureDefinition/lebensphase').valueCodeableConcept</code></td><td>mii-lm-symptom.Condition.KlinischRelevanterZeitraum.Lebensphase.bis</td><td>Lebensphase Ende</td></tr>
<tr><td><code>Conditon.extension.where(url='http://hl7.org/fhir/StructureDefinition/condition-assertedDate')</code></td><td>mii-lm-symptom.Condition.Beobachtungszeitpunkt</td><td>Zeitpunkt der Beobachtung/Feststellung des Symptoms, Erkrankung, Diagnose, Disposition.</td></tr>
<tr><td><code>Condition.recordedDate</code></td><td>mii-lm-symptom.Condition.Dokumentationszeitpunkt</td><td>Zeitpunkt der Dokumentation das Symptoms, Erkrankung, Diagnose, Disposition</td></tr>
<tr><td><code>Condition.clinicalStatus</code></td><td>mii-lm-symptom.Condition.Status</td><td>Status des Symptoms, Erkrankung, Diagnose, Disposition: "Aktiv", "Zustand nach", "in Remission", "beseitigt/geheilt"). Codesystem: http://terminology.hl7.org/CodeSystem/condition-clinical.</td></tr>
<tr><td><code>Condition.severity</code></td><td>mii-lm-symptom.Condition.Schweregrad</td><td>Schweregrad des Symptoms, Erkrankung, Diagnose, Disposition. Codesystem: SNOMED CT.</td></tr>
<tr><td><code>Condition.verificationStatus</code></td><td>mii-lm-symptom.Condition.Verifikationsstatus</td><td>Empirische, epistemologische, algorithmische, diagnostische Gewissheit  des Symptoms, Erkrankung, Diagnose, Disposition. Codesystem: http://terminology.hl7.org/CodeSystem/condition-ver-status.</td></tr>
<tr><td><code>Condition.evidence</code></td><td>mii-lm-symptom.Condition.ZugrundeliegendeBeobachtungEvidenz</td><td>Die dem Symptom, Erkrankung, Diagnose, Disposition zugrundeliegend Beobachtung</td></tr>
<tr><td><code>Condition.evidence.code.text</code></td><td>mii-lm-symptom.Condition.ZugrundeliegendeBeobachtungEvidenz.BeschreibungZugrundeliegendeBeobachtung</td><td>Natürlichsprachige Beschreibung einer dem Symptom zugrundeliegenden Beobachtung,  Symptoms, Erkrankung, Diagnose, Disposition</td></tr>
<tr><td><code>Condition.evidence.code</code></td><td>mii-lm-symptom.Condition.ZugrundeliegendeBeobachtungEvidenz.CodeZugrundeliegendeBeobachtung</td><td>Code der zugrundeliegenden Beobachtung des  Symptoms, Erkrankung, Diagnose, Disposition: SNOMED CT, LOINC</td></tr>
<tr><td><code>Condition.evidence.detail</code></td><td>mii-lm-symptom.Condition.ZugrundeliegendeBeobachtungEvidenz.LinkAufZugrundeliegendeBeobachtung</td><td>Link auf die dem Symptom zugrundeliegenden Beobachtung für das  Symptoms, Erkrankung, Diagnose, Disposition</td></tr>
<tr><td><code>Condition.stage</code></td><td>mii-lm-symptom.Condition.Stadium</td><td>Stadium der Condition</td></tr>
<tr><td><code>Condition.stage.summary</code></td><td>mii-lm-symptom.Condition.Stadium.Zusammenfassung</td><td>Einfache Zusammenfassung des Stadiums</td></tr>
<tr><td><code>Condition.stage.assessment</code></td><td>mii-lm-symptom.Condition.Stadium.Einschaetzung</td><td>Referenz auf eine formale Einschätzung des Stadiums (ClinicalImpression, DiagnosticReport, Observation)</td></tr>
<tr><td><code>Condition.stage.type</code></td><td>mii-lm-symptom.Condition.Stadium.ArtDerStadieneinteilung</td><td>Art der Stadieneinteilung</td></tr>
<tr><td><code>Condition.subject</code></td><td>mii-lm-symptom.Condition.Patient</td><td>Link auf Patient</td></tr>
<tr><td><code>Condition.encounter</code></td><td>mii-lm-symptom.Condition.Fall</td><td>Link auf Behandlungsfall</td></tr>
</tbody>
</table>

### Examples

- Example of a Condition resource: [mii-exa-symptom-vitreoretinochoroidopathy](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html)
