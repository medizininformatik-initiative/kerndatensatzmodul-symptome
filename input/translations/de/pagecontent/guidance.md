<!-- markdownlint-disable MD041 -->

> Diese Seite beschreibt
> Szenarien für die Anwendung des Moduls Symptome/klinischer Phänotyp. Die
> fachlichen Bezüge zu anderen KDS-Modulen beschreibt die
> [Anleitung für Implementierende](implementer-guidance.html); das
> Informationsmodell die Seiten [Logische Modelle](logical-models.html) und
> [UML-Diagramme](uml-diagrams.html).
> Der Abschnitt [Patientenverlauf](#patientenverlauf) zeigt, wie die Beispielinstanzen
> zusammenhängen.
{: .ig-highlight .ig-highlight-blue}

### Beschreibung von Szenarien für die Anwendung der Module

#### Messungen/Beobachtungen

1. Herzfrequenz = 80/min
2. QT-Zeit = 400 ms
3. Körpergewicht = 80 kg
4. Systolischer Blutdruck = 150 mm Hg
5. Laborwerte (diese würden eher im entsprechenden KDS Modul Labor abgebildet
   werden)
6. Knochendichte, T-Score < - 2,5
7. Klinische Zeichen: abdominelle Spannung, Halsvenen gestaut
8. Klinische Scores: APGAR Score, Glasgow Coma Score
9. Persönliche Eigenschaften: Haar-, Augen- und Hautfarbe
10. (Sozial-) anamnestische Eigenschaften: Tabak-Konsum, familiäre
    Unterstützung, kognitiver Status
11. Eigenschaften wie der Schwangerschaftsstatus

#### Zusammengesetzte Messungen/Beobachtungen

Inhaltlich zusammengehörige Messungen können als Komponenten einer
übergeordneten Messung dargestellt werden:

12. Parameter einer Lungenfunktionstestung vor und nach Bronchospasmolyse
13. Blutdruckmessungen, systolisch/diastolisch oder vor und nach Belastung

Beispiel: [Blutdruck](Observation-mii-exa-symptom-blood-pressure.html) mit systolischer und diastolischer
Komponente.

Die Bezugsstruktur von klinisch aufeinander bezogenen Messungen können durch
hierarchische Verlinkung in Teile-Ganzes-Strukturen repräsentiert werden.
Ebenso kann die Art der Messung und die Durchführung von Messungen (Procedure)
in der Observation repräsentiert werden.

#### Befunde und Diagnosen (von Ärzt*innen festgestellt)

1. Herzfrequenz (altersgemäß) im Normbereich
2. QT-Zeit im Normbereich
3. Verkehrsunfall
4. Risiko für Stürze
5. Ehemaliger Raucher
6. Familiäres Risiko für Herz-Kreislauf-Erkrankungen
7. Erhöhte Belastung durch übertragbare Erkrankungen
8. Risiko für spezifische Infektionen nach Auslandsaufenthalt
9. Diagnosen: Diabetes, Tumor mit Lokalisation (würde aber in der Regel im
   entsprechenden KDS-Modul repräsentiert werden)

Die Abgrenzung zwischen Befundung (Condition) und Messungen/Beobachtungen
(Observation) ist oft nicht exakt möglich; im Grenzbereich würde eine
Repräsentation als Observation der Condition oft vorgezogen. Eine Festlegung
kann nur für einen konkreten Anwendungskontext (in einem spezifischen
Implementation-Guide) erfolgen.

#### Messung und zugehöriger Befund

Befunde können auf die Evidenz / den Grund (die Beobachtung/Messung) bezogen
werden:

1. Herzfrequenz bei 80/min im Normbereich
2. Körpergewicht (80 kg) bei Körpergröße (180 cm) im Normbereich

Beispiel: Die Condition [wiederkehrender Brustschmerz](Condition-mii-exa-symptom-chestpain-condition.html)
verweist in `evidence.detail` auf die zugrundeliegende Observation.

#### Symptome (von Patient*innen berichtet)

Berichtete Symptome werden in der Regel als Observation abgebildet, siehe
[Symptom als Observation oder Condition](profiles.html#symptom-als-observation-oder-condition).

1. Husten
2. Heiserkeit
3. Luftnot (bei Belastung)
4. Schwäche, Müdigkeit
5. Schmerzen (in den Beinen (nach 50 m Gehstrecke))
6. Niedergeschlagenheit
7. Verletzung (an der Hand (nach Sport-Unfall))
8. Kopfschmerzen
9. Übelkeit
10. Erbrechen
11. Schwindel
12. Bewusstlosigkeit

Beispiel: [Brustschmerz](Observation-mii-exa-symptom-chestpain.html).

#### Gruppen/Komplexe von Symptomen/klinischen Zeichen

Symptome/klinische Zeichen können zu zusammengehörenden Symptomkomplexen
(Syndromen) zusammengefasst werden.

1. Ptosis, Miosis, Enophthalmus ⇒ Horner Syndrom
2. SARS

### Patientenverlauf

Die [Beispielinstanzen](examples.html) eines synthetischen
[Patienten](Patient-mii-exa-symptom-patient-1.html) zeigen, wie die Szenarien zusammenwirken. Jeder Schritt
verlinkt die zugehörigen Instanzen.

| Schritt | Was geschieht | Wie es abgebildet wird |
|---------|---------------|------------------------|
| 1. 10.03.2026: [erster Kontakt](Encounter-mii-exa-symptom-encounter-1.html) | Die Funktionsfähigkeit des Patienten wird erhoben. | Der [Barthel-Index](Observation-mii-exa-symptom-barthel-index-collection.html) gruppiert den [Gesamtwert](Observation-mii-exa-symptom-barthel-index-total.html) und zehn Einzelfunktionen über `hasMember`. Das Ergebnis des [WHODAS 2.0](Observation-mii-exa-symptom-whodas-collection.html) ist ebenso abgebildet. |
| 2. September 2026 | Erstmals treten Brustschmerzen auf. Der genaue Tag ist nicht bekannt. | Dies wird später dokumentiert, in `onsetPeriod` der Condition aus Schritt 4. |
| 3. 30.11.2026: [zweiter Kontakt](Encounter-mii-exa-symptom-encounter-2.html) | Der Patient berichtet über Brustschmerzen. Der Blutdruck wird gemessen, und lange, schmale Finger fallen auf. Eine Trichterbrust wird ausgeschlossen. | Vier Observations: [Brustschmerz](Observation-mii-exa-symptom-chestpain.html) als Symptom, [Blutdruck](Observation-mii-exa-symptom-blood-pressure.html) mit Komponenten, [Arachnodaktylie](Observation-mii-exa-symptom-arachnodactyly.html) als vorhandener und [Trichterbrust](Observation-mii-exa-symptom-pectus-excavatum-absent.html) als abwesender Phänotyp, beide mit HPO kodiert. |
| 4. Derselbe Kontakt | Die Schmerzen kehren immer wieder, und es gibt noch keine Diagnose. Sie sollen längerfristig beobachtet werden. | Zusätzlich zur Observation eine Condition: [wiederkehrender Brustschmerz](Condition-mii-exa-symptom-chestpain-condition.html). `evidence.detail` verweist auf die Observation zum Brustschmerz aus Schritt 3. |

Alle Instanzen verweisen in `subject` auf den Patienten und in `encounter` auf den
Kontakt. Die folgende Suche liefert die Condition zusammen mit der
zugrundeliegenden Observation und dem Kontakt:

```
GET [base]/Condition?patient=mii-exa-symptom-patient-1&_include=Condition:evidence-detail&_include=Condition:encounter
```

Zwei Beispiele gehören nicht zu diesem Verlauf:

- [Brustschmerz, präkoordiniert](Observation-mii-exa-symptom-chestpain-precoordinated.html) ist eine alternative
  Darstellung des Symptoms aus Schritt 3, kein zweites Symptom. Siehe
  [Symptome finden und auswerten](symptom-search.html).
- [Vitreoretinochoroidopathie](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html) gehört zu einer
  [zweiten Patientin](Patient-mii-exa-symptom-patient-2.html). Das Beispiel zeigt, wie eine Lebensphase angegeben wird,
  wenn der genaue Beginn nicht bekannt ist.
