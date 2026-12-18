// The slices only document system URLs. Every derived profile inherits them, so keep
// them optional, the slicing open, and leave bindings to the derived profiles.
// Exception: ICD-10-GM and Alpha-ID are published annually, so their version is mandatory.
// Slice names and URLs of sct, icd10-gm, alpha-id and orphanet match the Diagnosis module.
RuleSet: CodeCodingSlicing
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open

RuleSet: CodeCodingHPO
* code.coding[hpo] ^short = "Human Phenotype Ontology (HPO)"
* code.coding[hpo] ^patternCoding.system = $HPO

Profile: MII_PR_Symptom_Observation
Parent: Observation
Id: mii-pr-symptom-observation
Title: "MII PR Symptom Observation"
Description: "Messungen oder Zuweisungen zu einem Patienten. Die meisten Beobachtungen sind einfache Entity/Value Paare, sie können aber auch komplex hierarchisch aufgebaut sein."
* ^url = "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/finding-observation"
* insert Translation(^description, en-US, Measurements and simple assertions made about a patient. Most observations are simple entity/value pairs\, but they can also have a complex hierarchical structure.)
* insert PR_CS_VS_Version
* insert Publisher
* ^abstract = true
* extension contains http://hl7.org/fhir/StructureDefinition/workflow-supportingInfo named associatedSymptomOrCondition 0..*
* extension[associatedSymptomOrCondition].valueReference only Reference(Observation or Condition)
* extension[associatedSymptomOrCondition] ^short = "Other symptoms or conditions that are associated with this symptom"
* identifier MS
* category MS
* status MS
* code MS
* insert CodeCodingSlicing
* code.coding contains hpo 0..*
* insert CodeCodingHPO
* subject MS
//* subject only https://www.medizininformatik-initiative.de/fhir/core/StructureDefinition/MII-Reference
* subject only Reference(Patient or Group)
* encounter MS
// Must Support applies to the listed data types only. The other types stay allowed.
* effective[x] MS
* effectiveDateTime MS
* effectivePeriod MS
* issued MS
* performer MS
* value[x] MS
* valueQuantity MS
* valueCodeableConcept MS
* valueString MS
* valueBoolean MS
* valueInteger MS
* valueRange MS
* dataAbsentReason MS
* interpretation MS
* note MS
* bodySite MS
* bodySite from $SNOMEDCTBodyStructures (preferred)
* bodySite.extension contains $bodySite-reference named bodySite 0..1
* method MS
* specimen MS
* device MS
* referenceRange MS
* hasMember MS
* derivedFrom MS
* component MS

Instance: mii-exa-symptom-arachnodactyly
InstanceOf: Observation
Usage: #example
Title: "Beispiel Phänotyp-Observation (Arachnodaktylie)"
Description: "Phänotyp Arachnodaktylie, kodiert mit HPO. Der Wert gibt an, dass das Merkmal vorhanden ist."
* status = #final "final"
* category = http://terminology.hl7.org/CodeSystem/observation-category#exam "Exam"
* effectiveDateTime = "2026-11-30"
* performer.extension.url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* performer.extension.valueCode = #masked
* subject = Reference(Patient/mii-exa-symptom-patient-1)
* code = $HPO#HP:0001166 "Arachnodactyly"
* valueCodeableConcept = $LOINC#LA9633-4 "Present"

Instance: mii-exa-symptom-chestpain
InstanceOf: Observation
Usage: #example
Title: "Beispiel Symptom-Observation (Brustschmerz)"
Description: "Symptom Brustschmerz, postkoordiniert nach dem HL7 Symptoms IG: Symptom in value, Körperstelle in bodySite, Schweregrad in component. Der ursprünglich dokumentierte präkoordinierte Code ist als zweites Coding mit userSelected angegeben."
* meta.profile = "http://hl7.org/fhir/uv/symptoms/StructureDefinition/SymptomObservation"
* status = #final "final"
* category = http://hl7.org/fhir/uv/symptoms/CodeSystem/SymptomTemporary#symptom "Symptom"
* code = $LOINC#75325-1 "Symptom"
* subject = Reference(Patient/mii-exa-symptom-patient-1)
* effectiveDateTime = "2026-11-30"
// performer is mandatory in the Symptoms IG and withheld for privacy reasons.
* performer.extension.url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* performer.extension.valueCode = #masked
* valueCodeableConcept.coding[0] = $SCT#22253000 "Pain"
* valueCodeableConcept.coding[1] = $SCT#29857009 "Chest pain"
* valueCodeableConcept.coding[1].userSelected = true
* bodySite = $SCT#51185008 "Thoracic structure"
* component.code = $LOINC#64750-3 "Severity of symptoms"
* component.valueCodeableConcept = $SCT#6736007 "Moderate severity"

// Same statement as mii-exa-symptom-chestpain, as a source system may document it.
Instance: mii-exa-symptom-chestpain-precoordinated
InstanceOf: Observation
Usage: #example
Title: "Beispiel Symptom-Observation (Brustschmerz, präkoordiniert)"
Description: "Symptom Brustschmerz, präkoordiniert: Ein einziger SNOMED-CT-Code enthält Symptom und Körperstelle."
* meta.profile = "http://hl7.org/fhir/uv/symptoms/StructureDefinition/SymptomObservation"
* status = #final "final"
* category = http://hl7.org/fhir/uv/symptoms/CodeSystem/SymptomTemporary#symptom "Symptom"
* code = $LOINC#75325-1 "Symptom"
* subject = Reference(Patient/mii-exa-symptom-patient-1)
* effectiveDateTime = "2026-11-30"
* performer.extension.url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* performer.extension.valueCode = #masked
* valueCodeableConcept = $SCT#29857009 "Chest pain"
* component.code = $LOINC#64750-3 "Severity of symptoms"
* component.valueCodeableConcept = $SCT#6736007 "Moderate severity"

Profile: MII_PR_Symptom_Condition
Parent: Condition
Id: mii-pr-symptom-condition
Title: "MII PR Symptom Condition"
Description: "Klinische Zustände, Probleme, Diagnosen oder andere Ereignisse und Situationen. Conditions können als Beschreibung von Krankheiten von Health Professionals dokumentiert sein. Ein Symptom wird nur dann als Condition abgebildet, wenn es längerfristig behandelt oder beobachtet wird oder für eine noch nicht gestellte Diagnose steht, sonst als Observation."
* ^url = "https://www.medizininformatik-initiative.de/fhir/modul-symptom/StructureDefinition/finding-condition"
* insert Translation(^description, en-US, Clinical states\, problems\, diagnoses or other events and situations. Conditions can be documented by health professionals as descriptions of diseases. A symptom is represented as a Condition only if it requires long-term management or tracking or stands in for a diagnosis that is not yet determined\, otherwise as an Observation.)
* insert PR_CS_VS_Version
* insert Publisher
* ^abstract = true
* extension contains $assertedDate named assertedDate 0..1 MS
* identifier MS
* clinicalStatus MS
* verificationStatus MS
* category MS
* severity MS
* code MS
* insert CodeCodingSlicing
* code.coding contains
    sct 0..* and
    icd10-gm 0..* and
    alpha-id 0..* and
    orphanet 0..* and
    hpo 0..* and
    meddra 0..*
* code.coding[sct] ^short = "SNOMED CT"
* code.coding[sct] ^patternCoding.system = $SCT
* code.coding[icd10-gm] ^short = "ICD-10-GM"
* code.coding[icd10-gm] ^patternCoding.system = "http://fhir.de/CodeSystem/bfarm/icd-10-gm"
* code.coding[icd10-gm].version 1.. MS
* code.coding[alpha-id] ^short = "Alpha-ID"
* code.coding[alpha-id] ^patternCoding.system = "http://fhir.de/CodeSystem/bfarm/alpha-id"
* code.coding[alpha-id].version 1.. MS
* code.coding[orphanet] ^short = "Orphanet (ORPHAcode)"
* code.coding[orphanet] ^patternCoding.system = "http://www.orpha.net"
* insert CodeCodingHPO
* code.coding[meddra] ^short = "Medical Dictionary for Regulatory Activities (MedDRA)"
* code.coding[meddra] ^patternCoding.system = $MEDDRA
* bodySite MS
* bodySite from $SNOMEDCTBodyStructures (preferred)
* bodySite.extension contains $bodySite-reference named bodySite 0..1
* bodySite.coding ^slicing.discriminator.type = #pattern
* bodySite.coding ^slicing.discriminator.path = "$this"
* bodySite.coding ^slicing.rules = #open
* bodySite.coding contains snomed-ct 0..*
* bodySite.coding[snomed-ct] ^short = "SNOMED CT"
* bodySite.coding[snomed-ct] ^patternCoding.system = $SCT
* subject MS
* encounter MS
* onset[x] MS
* onsetDateTime MS
* onsetAge MS
* onsetPeriod MS
// Life phase on Range, with the slice names of the Diagnosis module (HDB-1075).
* onsetRange MS
* onsetRange.extension contains $lebensphase named Lebensphase-Beginn 0..1 MS
* onsetRange.extension[Lebensphase-Beginn] ^short = "Lebensphase des Beginns"
* abatement[x] MS
* abatementDateTime MS
* abatementPeriod MS
* abatementRange MS
* abatementRange.extension contains $lebensphase named Lebensphase-Ende 0..1 MS
* abatementRange.extension[Lebensphase-Ende] ^short = "Lebensphase des Endes"
* recordedDate MS
* note MS
* evidence MS
* evidence.code MS
* evidence.detail MS
* stage MS
* stage.summary MS
* stage.assessment MS
* stage.type MS

Instance: mii-exa-symptom-vitreoretinochoroidopathy
InstanceOf: Condition
Usage: #example
Title: "Beispiel Condition (Vitreoretinochoroidopathie)"
Description: "Condition Autosomal-dominante Vitreoretinochoroidopathie"
* extension[0].url = $assertedDate
* extension[=].valueDateTime = "2023-10-30"
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active "Active"
* verificationStatus = http://terminology.hl7.org/CodeSystem/condition-ver-status#confirmed "Confirmed"
* code = $SCT#711162004 "Autosomal dominant vitreoretinochoroidopathy"
* subject = Reference(Patient/mii-exa-symptom-patient-2)
* recordedDate = "2023-10-30"
