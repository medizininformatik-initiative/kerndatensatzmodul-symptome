<!-- markdownlint-disable MD041 -->

> Dieses Modul enthält
> die folgenden Beispielinstanzen. Da die Profile MII PR Symptom Observation und MII PR
> Symptom Condition als **abstrakt** markiert sind, sind die Beispiele dazu
> Instanzen der FHIR-Basisressourcen Observation bzw. Condition (siehe den
> Hinweis auf den Profil-Seiten).
{: .ig-highlight .ig-highlight-blue}

| Beispiel | Typ | Beschreibung |
|----------|-----|--------------|
| [Beispiel Symptom-Observation (Brustschmerz)](Observation-mii-exa-symptom-chestpain.html) | Observation | Postkoordiniertes Symptom, konform zur Symptom Observation des HL7 Symptoms IG, mit Körperstelle, Schweregrad und ursprünglichem präkoordinierten Code |
| [Beispiel Symptom-Observation (Brustschmerz, präkoordiniert)](Observation-mii-exa-symptom-chestpain-precoordinated.html) | Observation | Dasselbe Symptom mit einem einzigen präkoordinierten SNOMED-CT-Code |
| [Beispiel Phänotyp-Observation (Arachnodaktylie)](Observation-mii-exa-symptom-arachnodactyly.html) | Observation | Phänotyp-Observation mit Vorhandensein/Abwesenheits-Angabe (LOINC `LA9633-4` „Present“ aus der Antwortliste LL1937-3) |
| [Beispiel Phänotyp-Observation (Trichterbrust, abwesend)](Observation-mii-exa-symptom-pectus-excavatum-absent.html) | Observation | Phänotyp, der untersucht wurde und nicht vorhanden ist (LOINC `LA9634-2` „Absent“) |
| [Beispiel Messung mit Komponenten (Blutdruck)](Observation-mii-exa-symptom-blood-pressure.html) | Observation | Systolischer und diastolischer Wert als Komponenten, konform zum FHIR-Profil Blood Pressure |
| [Beispiel Condition (wiederkehrender Brustschmerz)](Condition-mii-exa-symptom-chestpain-condition.html) | Condition | Symptom, das längerfristig beobachtet wird und für das noch keine Diagnose gestellt ist. `evidence.detail` verweist auf die Observation zum Brustschmerz, `onsetPeriod` gibt an, wann das Symptom begann |
| [Beispiel Condition (Vitreoretinochoroidopathie)](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html) | Condition | Klinischer Zustand, dessen Beginn als Lebensphase (Kindheit) in `onsetRange` angegeben ist |
| [Beispiel Funktionsassessment (Barthel-Index, Gruppierung)](Observation-mii-exa-symptom-barthel-index-collection.html) | Observation | Gruppierung nach dem Muster der Functional Assessment Collection des HL7 Symptoms IG, verweist auf Gesamtwert und zehn Einzelfunktionen |
| [Beispiel Funktionsassessment (Barthel-Index, Gesamtwert)](Observation-mii-exa-symptom-barthel-index-total.html) | Observation | Gesamtwert nach dem Muster der Functional Assessment Observation, mit ICF-Kategorien |
| [Beispiel Funktionsassessment (WHODAS 2.0, Gruppierung)](Observation-mii-exa-symptom-whodas-collection.html) | Observation | Gruppierung eines WHODAS 2.0 mit 12 Items, verweist auf den Gesamtwert |
| [Beispiel Funktionsassessment (WHODAS 2.0, Gesamtwert)](Observation-mii-exa-symptom-whodas-total.html) | Observation | Gesamtwert als einfache Summe von 0 bis 48 |

Die Beispiele veranschaulichen die Szenarien der Seite [Anleitung](guidance.html).
Der Abschnitt [Patientenverlauf](guidance.html#patientenverlauf) erklärt Schritt für
Schritt, wie sie zusammenhängen.
`meta.profile` ist nur angegeben, wenn ein veröffentlichtes konkretes Profil zutrifft.
Die beiden Conditions haben keines, weil die Profile dieses Moduls abstrakt sind. Die
beiden Phänotyp-Observations sind mit HPO kodiert und entsprechen dem Profil Phenotype
Observation des [Phenomics Exchange IG](https://hl7.org/fhir/uv/phenomics-exchange/2026Jan/en/).
Sie geben es nicht an, weil dieser Leitfaden nur als Ballot-Version (1.0.0-ballot)
vorliegt und sich noch ändern kann. Die Patienten und Kontakte entsprechen den Profilen
`Patient` und `KontaktGesundheitseinrichtung` des Basismoduls 2027.0.0. Alle Beispiele sind
synthetisch und in `meta.security` als Testdaten gekennzeichnet (`HTEST`).

Jede Artefakt-Seite zeigt die Beispielinstanz in den Reitern *XML* und *JSON*.
