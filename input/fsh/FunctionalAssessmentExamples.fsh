// Functional assessments classified with ICF: Barthel index and WHODAS 2.0. Both
// follow the pattern of the HL7 Symptoms IG 1.0.0 (profiles: FunctionalAssessment.fsh): a FunctionalAssessmentCollection
// without a value groups FunctionalAssessmentObservations (hasMember) that
// carry one result each. Observation.code names the instrument or item, the
// ICF domains are categories.
//
// Barthel index:
// - LOINC codes: same as in the KBV Ueberleitungsbogen 1.0.0 (items, total).
// - ICF categories: ConceptMap LOINCtoICFBarthel of PACIO PFE 3.0.0-ballot.
//   Exception: stairs is d4551, because d451 does not exist in ICF 2005.
// - The KBV profile references the items from the total score. Here the
//   collection does, because the Symptoms IG forbids hasMember on results.
//
// WHODAS 2.0 (12 items, simple sum 0-48, same as in the module PROMs):
// - SNOMED CT codes, because LOINC has none for WHODAS.
// - Only the total score. The items belong in the QuestionnaireResponse.
//
// Both:
// - performer is masked: it is not used in the MII infrastructure for privacy
//   reasons, but the Symptoms IG requires it (1..1).
// - The ICF codes carry no display: ICF 2005 on the MII terminology server has
//   none, the German texts come from the BfArM supplement.

RuleSet: FunctionalAssessmentContext
* insert TestDataLabel
* status = #final
* category[survey] = $ObsCat#survey
* subject = Reference(Patient/mii-exa-symptom-patient-1)
* encounter = Reference(Encounter/mii-exa-symptom-encounter-1)
* effectiveDateTime = "2026-03-10T10:00:00+01:00"
* performer.extension.url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* performer.extension.valueCode = #masked

RuleSet: BarthelItem(loinc, display, icf, points)
* insert FunctionalAssessmentContext
* category[functionalDomain] = $ICF|2005#{icf}
* code = $LOINC#{loinc} {display}
* valueQuantity = {points} $UCUM#1 "Punktwert"

Instance: mii-exa-symptom-barthel-index-collection
InstanceOf: MII_PR_Symptom_Functional_Assessment_Collection
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Gruppierung)"
Description: "Gruppiert Gesamtwert und Einzelfunktionen eines Barthel-Index nach dem Muster der Functional Assessment Collection des HL7 Symptoms IG."
* insert FunctionalAssessmentContext
* category[functionalDomain][0] = $ICF|2005#b
* category[functionalDomain][+] = $ICF|2005#d
* code = $LOINC#96762-0 "Barthel index panel"
* hasMember[0] = Reference(mii-exa-symptom-barthel-index-total)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-feeding)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-transfer)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-grooming)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-toileting)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-bathing)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-mobility)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-stairs)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-dressing)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-bowel)
* hasMember[+] = Reference(mii-exa-symptom-barthel-index-bladder)

Instance: mii-exa-symptom-barthel-index-total
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Gesamtwert)"
Description: "Gesamtwert eines Barthel-Index (Summe der zehn Einzelfunktionen) nach dem Muster der Functional Assessment Observation des HL7 Symptoms IG."
* insert FunctionalAssessmentContext
* category[functionalDomain] = $ICF|2005#d
* code.coding[0] = $LOINC#96761-2 "Total score Barthel Index"
* code.coding[+] = $SCT#725594005 "Barthel Index of Activities of Daily Living score"
* valueQuantity = 65 $UCUM#1 "Punktwert"

Instance: mii-exa-symptom-barthel-index-feeding
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Essen)"
Description: "Einzelfunktion Essen eines Barthel-Index."
* insert BarthelItem(83184-2, "Feeding or eating - functional ability", d550, 10)

Instance: mii-exa-symptom-barthel-index-transfer
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Aufsetzen und Umsetzen)"
Description: "Einzelfunktion Aufsetzen und Umsetzen eines Barthel-Index."
* insert BarthelItem(83185-9, "Transferring - functional ability", d420, 10)

Instance: mii-exa-symptom-barthel-index-grooming
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Sich waschen)"
Description: "Einzelfunktion Sich waschen eines Barthel-Index."
* insert BarthelItem(96767-9, "Grooming - functional ability", d520, 5)

Instance: mii-exa-symptom-barthel-index-toileting
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Toilettenbenutzung)"
Description: "Einzelfunktion Toilettenbenutzung eines Barthel-Index."
* insert BarthelItem(83183-4, "Toileting - functional ability", d530, 5)

Instance: mii-exa-symptom-barthel-index-bathing
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Baden und Duschen)"
Description: "Einzelfunktion Baden und Duschen eines Barthel-Index."
* insert BarthelItem(83181-8, "Bathing - functional ability", d510, 0)

Instance: mii-exa-symptom-barthel-index-mobility
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Aufstehen und Gehen)"
Description: "Einzelfunktion Aufstehen und Gehen eines Barthel-Index."
* insert BarthelItem(83186-7, "Ambulation - functional ability", d4, 10)

Instance: mii-exa-symptom-barthel-index-stairs
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Treppensteigen)"
Description: "Einzelfunktion Treppensteigen eines Barthel-Index."
* insert BarthelItem(96758-8, "Stairs - functional ability", d4551, 0)

Instance: mii-exa-symptom-barthel-index-dressing
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, An- und Auskleiden)"
Description: "Einzelfunktion An- und Auskleiden eines Barthel-Index."
* insert BarthelItem(83182-6, "Dressing - functional ability", d540, 5)

Instance: mii-exa-symptom-barthel-index-bowel
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Stuhlkontinenz)"
Description: "Einzelfunktion Stuhlkontinenz eines Barthel-Index."
* insert BarthelItem(96759-6, "Bowel control - functional ability", b525, 10)

Instance: mii-exa-symptom-barthel-index-bladder
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (Barthel-Index, Harnkontinenz)"
Description: "Einzelfunktion Harnkontinenz eines Barthel-Index."
* insert BarthelItem(96760-4, "Bladder control - functional ability", b620, 10)

Instance: mii-exa-symptom-whodas-collection
InstanceOf: MII_PR_Symptom_Functional_Assessment_Collection
Usage: #example
Title: "Beispiel Funktionsassessment (WHODAS 2.0, Gruppierung)"
Description: "Gruppiert das Ergebnis eines WHODAS 2.0 (12 Items)."
* insert FunctionalAssessmentContext
* category[functionalDomain] = $ICF|2005#d
* code = $SCT#1354559009 "WHODAS (World Health Organization Disability Assessment Schedule) 2.0 12-item short version"
* hasMember = Reference(mii-exa-symptom-whodas-total)

Instance: mii-exa-symptom-whodas-total
InstanceOf: MII_PR_Symptom_Functional_Assessment_Observation
Usage: #example
Title: "Beispiel Funktionsassessment (WHODAS 2.0, Gesamtwert)"
Description: "Gesamtwert eines WHODAS 2.0 (12 Items, einfache Summe von 0 bis 48). Höhere Werte bedeuten eine stärkere Beeinträchtigung."
* insert FunctionalAssessmentContext
* category[functionalDomain] = $ICF|2005#d
* code = $SCT#1354562007 "WHODAS (World Health Organization Disability Assessment Schedule) 2.0 12-item short version score"
* valueQuantity = 17 $UCUM#1 "Punktwert"
