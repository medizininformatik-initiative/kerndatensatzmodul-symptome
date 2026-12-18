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
| [Beispiel Condition (Vitreoretinochoroidopathie)](Condition-mii-exa-symptom-vitreoretinochoroidopathy.html) | Condition | Condition-Ressource für einen klinischen Zustand |
| [Beispiel Funktionsassessment (Barthel-Index, Gruppierung)](Observation-mii-exa-symptom-barthel-index-collection.html) | Observation | Gruppierung nach dem Muster der Functional Assessment Collection des HL7 Symptoms IG, verweist auf Gesamtwert und zehn Einzelfunktionen |
| [Beispiel Funktionsassessment (Barthel-Index, Gesamtwert)](Observation-mii-exa-symptom-barthel-index-total.html) | Observation | Gesamtwert nach dem Muster der Functional Assessment Observation, mit ICF-Kategorien |
| [Beispiel Funktionsassessment (WHODAS 2.0, Gruppierung)](Observation-mii-exa-symptom-whodas-collection.html) | Observation | Gruppierung eines WHODAS 2.0 mit 12 Items, verweist auf den Gesamtwert |
| [Beispiel Funktionsassessment (WHODAS 2.0, Gesamtwert)](Observation-mii-exa-symptom-whodas-total.html) | Observation | Gesamtwert als einfache Summe von 0 bis 48 |

Jede Artefakt-Seite zeigt die Beispielinstanz in den Reitern *XML* und *JSON*.
