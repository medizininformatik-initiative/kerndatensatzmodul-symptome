# Anleitung für Implementierende - MII IG Symptom v2027.0.0

## Anleitung für Implementierende

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

### Kontext im Gesamtprojekt / Bezüge zu anderen Modulen

Die Vielfalt zusammenfassender klinischer Angaben zu Befunden, Messungen und zum Status von Patienten, wie Untersuchungsergebnisse, aktuelle und historische Krankheiten, Symptome und ggf. auch Krankheitsveranlagungen, kann nicht allein mit dem Modul Diagnose oder spezifischen Erweiterungsmodulen repräsentiert werden. Die zusammenfassenden Angaben/Bezeichnungen zu Zuständen stammen aus unterschiedlichen Quellen wie Beobachtungen, Untersuchungen und Eigen- oder Fremd-Anamnesen. Weitere Quellen können mittels NLP oder mathematischer Modelle algorithmisch abgeleitete Beobachtungen und Klinische Zustände sein. Angaben zu Beobachtungen und klinischen Zuständen werden aktuell in einzelnen konsortialen Use Cases (z.B. SMITH Phänotypisierungspipeline) und den übergreifenden Verbundprojekten CORD_MI, POLAR_MI und COVID-19 assoziierten Projekten benötigt.

Conditions sind Gesundheitsstatus wie Diagnosen oder Probleme, die in der Regel von medizinischem Fachpersonal zugeordnet werden. Sie werden durch einen einzelnen Code angegeben, z. B. aus der Findings-Hierarchie aus Snomed CT.

Observations sind Beobachtungen, die von Patient:innen berichtet, von medizinischem Fachpersonal in einem diagnostischen Prozess erhoben oder durch Sensoren gemessen werden und aus einem Code/Werte-Paar bestehen. Symptome sind in der Regel Observations; die Ausnahmen beschreibt der Abschnitt [Symptom als Observation oder Condition](profiles.md#symptom-als-observation-oder-condition). Mit dem Code wird angegeben, was gemessen/beobachtet wird (z. B. Herzfrequenz, Hautfarbe, Gewicht, Temperatur). Der Wert gibt den Messwert an (z. B. 80, blass, 80,5 kg, 37,0 ˚C). Er kann unterschiedliche Skalenniveaus annehmen und entsprechende Einheiten besitzen.

Das Modul Symptom/Phänotyp wird immer dann genutzt, wenn es (noch) kein spezifisches Modul für eine Condition bzw. Observation gibt. Das Modul Symptom/Phänotyp soll dabei als ein Template für Modul-Autoren zur Modellierung von Diagnosen, Symptomen und Observations verstanden werden, das in übergeordneten Modulen Anwendung findet, damit über Module hinweg Konsistenz von Condition und Observation erhalten werden kann.

1. Mit ICD-10-GM kodierte Diagnosen werden nach den Vorgaben des Moduls Diagnose bereitgestellt. Dieses Modul deckt Symptome, Befunde und Zustände ab, für die es kein spezifischeres Modul gibt. Es gibt für`Condition.code`kein Terminologiesystem vor, um möglichst große Flexibilität zu erlauben.
1. Das Modul Labor enthält Beobachtungen in Form von Laborbefunden und ist für Laborwerte in der Regel zu bevorzugen. Ein Laborwert ist an`Observation.category`(`laboratory`) und`Observation.code`zu erkennen, nicht an dem Profil, zu dem er konform ist.
1. Dort wo kodierte Befunde/Beobachtungen in dafür vorgesehen spezifischen Modulen vorhanden sind, gelten Eintragungen im Modul Symptome/klinischer Phänotyp als zusätzliche (ergänzende) Informationen.
1. Das Modul Symptome/klinischer Phänotyp ist gegenüber spezifischen Modulen in der Regel nachgeordnet. Es kann dazu dienen, klinische Informationen, die nicht spezifisch abgebildet sind, darzustellen. Es ist immer in einem spezifischen Anwendungskontext zu prüfen, ob und wie das Modul Symptome/klinischer Phänotyp genutzt werden kann und soll.

1. Familienbeziehungen, die für Familienanamnesen und die Beschreibung von erblichen Erkrankungen von Bedeutung sind, werden nicht in diesem Modul abgebildet.

#### Profile legen keinen Kontext fest

Module und ihre Profile schließen sich nicht gegenseitig aus. Sie sind unterschiedliche Sichten auf dieselben Daten mit jeweils eigenen Vorgaben. Eine Ressource kann daher zu Profilen aus mehreren Modulen konform sein.

Konformität zu einem Profil bedeutet nur, dass eine Ressource die Vorgaben dieses Profils erfüllt. Das Modul, das ein Profil definiert, sagt nichts darüber aus, in welchem Kontext die Daten erhoben wurden:

* Eine Condition, die zum Condition-Profil dieses Moduls konform ist, ist nicht zwangsläufig ein Symptom. Sie kann auch eine Diagnose oder ein Problem sein.
* Eine Observation, die zum Observation-Profil dieses Moduls konform ist, ist nicht zwangsläufig ein von Patient:innen berichtetes Symptom. Sie kann auch eine Messung oder ein Phänotyp sein.

`meta.profile` enthält Metadaten. Es gibt an, zu welchen Profilen eine Ressource konform sein soll, nicht woher die Daten stammen. Auswertungen SOLLEN Daten daher anhand ihres Inhalts auswählen:

| | |
| :--- | :--- |
| Was wird ausgesagt? | `code`,`value[x]`,`category` |
| In welchem Behandlungskontext? | `encounter` |
| Durch wen und wie? | `Observation.performer`,`Observation.method`,`Observation.device` |
| Wann? | `effective[x]`,`onset[x]`,`recordedDate` |
| Wie gesichert ist es? | `Condition.verificationStatus` |

#### Beziehung zum Modul Person

Die Zuordnung von Symptomen/Phänotypen zu einem Patienten bzw. einer Patientin erfolgt über Referenzen vom Modul Symptome/klinischer Phänotyp zum MODUL [PERSON](https://medizininformatik-initiative.github.io/kerndatensatz-basis/2027.0.0).

### Funktionsfähigkeit und Behinderung (ICF)

Für Assessments der Funktionsfähigkeit leitet dieses Modul zwei Profile vom HL7 Symptoms IG (Version 1.0.0) ab. Konforme Instanzen sind damit auch konform zum Symptoms IG.

| | | |
| :--- | :--- | :--- |
| [Functional Assessment Collection](StructureDefinition-mii-pr-symptom-functional-assessment-collection.md) | [Symptoms IG](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-FunctionalAssessmentCollection.html) | gruppiert die Ergebnisse über`hasMember`, selbst ohne`value[x]`und`component` |
| [Functional Assessment Observation](StructureDefinition-mii-pr-symptom-functional-assessment-observation.md) | [Symptoms IG](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-FunctionalAssessmentObservation.html) | enthält genau ein Ergebnis in`value[x]` |

Das Muster stammt aus dem US-amerikanischen [PACIO Personal Functioning and Engagement IG](https://hl7.org/fhir/us/pacio-pfe/STU2/) (PFE, Version 2.0.0). Das Symptoms IG hat dessen Profile ohne die Bezüge zu US Core international nutzbar gemacht. Das PFE IG enthält ergänzende Hinweise und Beispiele.

| | |
| :--- | :--- |
| `category` | `survey`und die betroffenen ICF-Kategorien (`http://hl7.org/fhir/sid/icf`) |
| `code` | das Instrument in der Collection, das einzelne Item oder der Gesamtwert in der Observation, z. B. mit LOINC |
| `value[x]` | das Ergebnis, nur in der Functional Assessment Observation |
| `derivedFrom` | die QuestionnaireResponse, falls vorhanden |
| `performer` | die durchführende Person, im Symptoms IG verpflichtend (1..1) |

Wird `performer` aus Datenschutzgründen nicht übermittelt, enthält das Element nur die Extension [data-absent-reason](http://hl7.org/fhir/StructureDefinition/data-absent-reason) mit dem Wert `masked`. So bleibt die Instanz konform zum Symptoms IG.

**Beispiel Barthel-Index:** [Gruppierung](Observation-mii-exa-symptom-barthel-index-collection.md) und [Gesamtwert](Observation-mii-exa-symptom-barthel-index-total.md), dazu die zehn Einzelfunktionen. Die LOINC-Codes entsprechen dem Überleitungsbogen der KBV, die ICF-Kategorien folgen der [Zuordnung des PFE IG](https://hl7.org/fhir/us/pacio-pfe/3.0.0-202609-ballot/ConceptMap-LOINCtoICFBarthel.html) (Ballot-Version 3.0.0). Abweichend davon steht für Treppensteigen `d4551`, da `d451` in der ICF 2005 nicht enthalten ist.

**Beispiel WHODAS 2.0:** [Gruppierung](Observation-mii-exa-symptom-whodas-collection.md) und [Gesamtwert](Observation-mii-exa-symptom-whodas-total.md) der Version mit 12 Items. Der europäische Basisdatensatz für seltene Erkrankungen ([ERDRI-CDS](https://eu-rd-platform.jrc.ec.europa.eu/sites/default/files/CDS/EU_RD_Platform_CDS_Final.pdf), Element 8.1) sieht ein Behinderungsprofil oder einen Score nach ICF vor und verweist dafür auf den WHODAS.

**ICF-Beurteilungsmerkmale:** Die direkte Einstufung einer ICF-Kategorie mit Beurteilungsmerkmalen der WHO, z. B. `d450.32` für Leistung und Leistungsfähigkeit beim Gehen, wird derzeit nicht abgedeckt.

**Auswirkung eines Symptoms:** Beeinträchtigt ein Symptom die Funktionsfähigkeit, sieht die [Symptom Observation](https://hl7.org/fhir/uv/symptoms/STU1/en/StructureDefinition-SymptomObservation.html) des Symptoms IG dafür die Komponente `impact` vor. Ihr Code ist eine ICF-Kategorie; die Komponente kann auf eine Functional Assessment Collection verweisen.

**Behinderung als Befund:** Eine ärztlich festgestellte Behinderung oder Funktionsstörung ist eine Condition. Sie kann über `evidence.detail` auf das Assessment verweisen. Eine ICF-Kategorie allein eignet sich nicht als `Condition.code`, weil ICF-Kodes ohne Beurteilungsmerkmal keine Aussage über das Vorliegen eines Problems treffen.

**Fragebögen:** Die Fragebögen selbst und die Antworten von Patient:innen, z. B. zu EQ-5D oder WHODAS, behandelt das [Modul PROMs](https://medizininformatik-initiative.github.io/kerndatensatzmodul-proms/2027.0.0-ballot/).

**Version der ICF:** Das BfArM veröffentlicht die Ausgabe 2005. Andere Terminologieserver liefern unter derselben URL eine andere Ausgabe, z. B. 2017. Daher MUSS die verwendete Ausgabe in `Coding.version` angegeben werden (Invariante `mii-fa-2`).

