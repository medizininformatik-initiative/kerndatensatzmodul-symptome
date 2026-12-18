<!-- markdownlint-disable MD041 -->

> Diese Seite zeigt am
> Beispiel Brustschmerz, wie sich Symptome finden und auswerten lassen, die mit
> präkoordinierten oder postkoordinierten SNOMED-CT-Codes dokumentiert sind. Die
> Modellierung beschreibt der Abschnitt
> [Präkoordinierte und postkoordinierte Symptome](profiles.html#präkoordinierte-und-postkoordinierte-symptome).
{: .ig-highlight .ig-highlight-blue}

### Zwei Varianten desselben Symptoms

#### Präkoordiniert

Ein Code enthält Symptom und Körperstelle
([vollständiges Beispiel](Observation-mii-exa-symptom-chestpain-precoordinated.html)):

{% fragment Observation/mii-exa-symptom-chestpain-precoordinated JSON EXCEPT:code|value|bodySite|component %}

#### Postkoordiniert (empfohlen)

Symptom und Körperstelle sind getrennt angegeben. Der ursprüngliche
präkoordinierte Code bleibt als zweites `Coding` erhalten
([vollständiges Beispiel](Observation-mii-exa-symptom-chestpain.html)):

{% fragment Observation/mii-exa-symptom-chestpain JSON EXCEPT:code|value|bodySite|component %}

### Suche mit der FHIR-API

Die Suche nach einem bestimmten Symptom kombiniert den LOINC-Code für „Symptom“
mit dem SNOMED-CT-Code (URLs ohne Prozentkodierung dargestellt). Für den
präkoordinierten Code:

```
GET [base]/Observation?code-value-concept=http://loinc.org|75325-1$http://snomed.info/sct|29857009
```

Für die postkoordinierte Form ergänzt der Suchparameter `body-site` die
Körperstelle:

```
GET [base]/Observation?code-value-concept=http://loinc.org|75325-1$http://snomed.info/sct|22253000&body-site=http://snomed.info/sct|51185008
```

| Suche | Präkoordiniert | Postkoordiniert mit ursprünglichem Code | Nur postkoordiniert |
|-------|----------------|-----------------------------------------|---------------------|
| `29857009` Chest pain | gefunden | gefunden | **nicht gefunden** |
| `22253000` Pain | **nicht gefunden** | gefunden | gefunden, aber auch Schmerzen an jeder anderen Körperstelle |
| `22253000` Pain mit `body-site` `51185008` Thorax | **nicht gefunden** | gefunden | gefunden |

Die erste und die letzte Suche finden zusammen alle drei Varianten. Dabei ist zu
beachten:

- **Den ursprünglichen Code erhalten.** Damit sind auch postkoordinierte Daten mit
  derselben einfachen Suche auffindbar.
- **`body-site` ist von der MII definiert.** FHIR R4 enthält keinen
  [Suchparameter](https://hl7.org/fhir/R4/observation.html#search) für
  `Observation.bodySite`. Das Meta-Modul des Kerndatensatzes stellt
  [einen Suchparameter](https://medizininformatik-initiative.github.io/kerndatensatz-meta/2027.0.0/de/SearchParameter-mii-sp-meta-observation-bodysite.html)
  bereit, der auf dem Server geladen sein muss. Ohne ihn muss die Körperstelle
  nach dem Abruf ausgewertet werden.
- **Diese Suchen finden nur exakte Codes.** Speziellere Symptome oder
  Körperstellen werden nicht gefunden. Der nächste Abschnitt zeigt, wie sie sich
  einbeziehen lassen.
- **Immer `Observation.code` angeben.** Eine Suche nur nach dem Wert liefert auch
  abwesende Symptome (LOINC `111551-8`).

### Speziellere Konzepte mit SNOMED CT einbeziehen

SNOMED CT definiert Brustschmerz (`29857009`) als Schmerz mit der Lokalisation
Thorax (`51185008`). Diese Definition verbindet beide Varianten. Ein
Terminologieserver kann sie mit der Expression Constraint Language (ECL)
auswerten:

| Zweck | ECL-Ausdruck | Konzepte |
|-------|--------------|----------|
| A: Brustschmerz und Unterbegriffe | `<< 22253000 : 363698007 = << 51185008` | 131 |
| B: Schmerz und Unterbegriffe | `<< 22253000` | 1334 |
| C: Thorax und seine Teile | `<< 51185008` | 4089 |

Die Zahlen beziehen sich auf die SNOMED CT German Edition 20261115. In dieser
Version liefert Ausdruck A dieselben Konzepte wie `<< 29857009`.

**Schritt 1:** Die drei Ausdrücke auf einem Terminologieserver expandieren:

```
GET [terminology-server]/ValueSet/$expand?url=http://snomed.info/sct/11000274103/version/20261115?fhir_vs=ecl/[expression]
```

**Schritt 2:** Die Symptome abrufen:

```
GET [base]/Observation?code=http://loinc.org|75325-1&patient=[id]
```

**Schritt 3:** Alle Observations auswählen, die eine dieser Bedingungen erfüllen:

- **Präkoordiniert:** Ein Code in `valueCodeableConcept` ist in A enthalten.
- **Postkoordiniert:** Ein Code in `valueCodeableConcept` ist in B **und** ein Code
  in `bodySite` ist in C enthalten.

So werden alle drei Varianten gefunden, postkoordinierte Kopfschmerzen dagegen
nicht. Eine Observation, die beide Bedingungen erfüllt, zählt einmal.

### Hinweise zur Auswertung

- **Den Umfang bewusst wählen.** A enthält auch speziellere Konzepte wie
  Brustdrüsenschmerz und stabile Angina pectoris. Ist nur das allgemeine Symptom
  gefragt, wird statt A nur `29857009` verwendet.
- **Die SNOMED-CT-Version angeben.** Die Expansionen ändern sich zwischen den
  Versionen.
- **Die Varianten vereinheitlichen.** Der Ausdruck `29857009 . 363698007` liefert
  die Lokalisation eines präkoordinierten Codes, hier `51185008`. Auswertungen
  nach Symptom und Körperstelle können beide Varianten dann gleich behandeln.
- **Conditions berücksichtigen.** Symptome, die längerfristig behandelt oder
  beobachtet werden, können als
  [Condition](profiles.html#symptom-als-observation-oder-condition) dokumentiert
  sein. Dort steht der Code in `Condition.code`, und `body-site` ist ein
  Standard-Suchparameter.
- **Server mit Terminologieunterstützung** können die Hierarchie mit den
  [Modifiern](https://hl7.org/fhir/R4/search.html#token) `:below` und `:in` schon bei der Suche auswerten. Sie
  lassen sich auch auf `body-site` anwenden. Die Unterstützung ist optional und
  unterschiedlich:

```
GET [base]/Observation?code=http://loinc.org|75325-1&value-concept:below=http://snomed.info/sct|29857009
GET [base]/Observation?code=http://loinc.org|75325-1&value-concept:in=http://snomed.info/sct?fhir_vs=ecl/<<29857009
```
