// Functional assessment classified with ICF (GitHub issue #32).
//
// The profiles are DERIVED from the HL7 Symptoms IG 1.0.0 instead of copied, so
// every conformant instance also conforms to the Symptoms IG. The pattern
// originates from PACIO PFE.
//
//   FunctionalAssessmentCollection   <- mii-pr-symptom-functional-assessment-collection
//   FunctionalAssessmentObservation  <- mii-pr-symptom-functional-assessment-observation
//
// Why an invariant and not a 1..1 on category[functionalDomain]: the slice is
// matched through a required binding, so it needs a terminology server that
// knows the ICF edition of the instance. tx.fhir.org does not have ICF 2005 and
// would reject correct instances.

Alias: $ICF = http://hl7.org/fhir/sid/icf
Alias: $symptoms-fa-collection = http://hl7.org/fhir/uv/symptoms/StructureDefinition/FunctionalAssessmentCollection
Alias: $symptoms-fa-observation = http://hl7.org/fhir/uv/symptoms/StructureDefinition/FunctionalAssessmentObservation

RuleSet: FunctionalAssessmentCommon
* insert PR_CS_VS_Version
* insert Publisher
* insert LicenseCodeableCCBY40
* insert CRMIShareableStructureDefinition
* insert CRMIPublishableStructureDefinition
* insert CRMIKnowledgeCapabilitiesStructureDefinition
* insert CRMIVersionPolicyStrict
* insert CRMIPackageSourceDefinitionalResource
* insert CRMIArtifactUsageProfile
* insert CRMIApprovalDate(2026-12-18)
* insert CRMIResourceEffectivePeriod
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C4876)
* insert CRMIArtifactContributors
* ^status = #active
* ^experimental = false
* ^date = "2026-12-18"
* ^purpose = "Constrain the Functional Assessment profiles of the HL7 Symptoms IG for consistent exchange of functional assessments in the MII Core Data Set."
* obeys mii-fa-1 and mii-fa-2
* category[functionalDomain] MS
* category[functionalDomain] ^short = "ICF-Kategorien, auf die sich das Assessment bezieht"
* performer ^comment = "Wird performer aus Datenschutzgründen nicht übermittelt, enthält das Element nur die Extension data-absent-reason mit dem Wert masked."

Profile: MII_PR_Symptom_Functional_Assessment_Collection
Parent: $symptoms-fa-collection
Id: mii-pr-symptom-functional-assessment-collection
Title: "MII PR Symptom Functional Assessment Collection"
Description: "Gruppiert die Ergebnisse eines Assessments der Funktionsfähigkeit. Abgeleitet von der Functional Assessment Collection des HL7 Symptoms IG."
* insert FunctionalAssessmentCommon
* code ^short = "Verwendetes Instrument"
* insert Translation(^description, en-US, Groups the results of a functional assessment. Derived from the Functional Assessment Collection of the HL7 Symptoms IG.)
* hasMember only Reference(MII_PR_Symptom_Functional_Assessment_Observation)

Profile: MII_PR_Symptom_Functional_Assessment_Observation
Parent: $symptoms-fa-observation
Id: mii-pr-symptom-functional-assessment-observation
Title: "MII PR Symptom Functional Assessment Observation"
Description: "Einzelnes Ergebnis eines Assessments der Funktionsfähigkeit, z. B. ein Item oder ein Gesamtwert. Abgeleitet von der Functional Assessment Observation des HL7 Symptoms IG."
* insert FunctionalAssessmentCommon
* code ^short = "Item oder Gesamtwert des Instruments"
* insert Translation(^description, en-US, Single result of a functional assessment\, e.g. an item or a total score. Derived from the Functional Assessment Observation of the HL7 Symptoms IG.)

Invariant: mii-fa-1
Description: "Es SOLL mindestens eine ICF-Kategorie mit Angabe der ICF-Version angegeben werden."
Severity: #warning
Expression: "category.coding.where(system = 'http://hl7.org/fhir/sid/icf' and version.exists()).exists()"

Invariant: mii-fa-2
Description: "Jede ICF-Kodierung in category MUSS die ICF-Version angeben."
Severity: #error
Expression: "category.coding.where(system = 'http://hl7.org/fhir/sid/icf').all(version.exists())"
