window.artifactsTableData = {
  "de": {
    "labels": {
      "type":        "Typ",
      "category":    "Kategorie",
      "useGrouping": "Gruppierung verwenden",
      "clearAll":      "Alle entfernen",
      "linkToSection": "Link zu diesem Abschnitt",
      "headings":      "Überschriften",
      "headingsFull":  "Vollständig",
      "headingsTitle": "Titel",
      "headingsNone":  "Keine"
    },
    "groupDescriptions": {
      "-dyn-capabilitystatement": "Die folgenden Artefakte definieren die spezifischen Fähigkeiten, die verschiedene Systemtypen haben müssen, um diesem Implementierungsleitfaden zu entsprechen. Von Systemen, die mit dem Implementierungsleitfaden konform sind, wird erwartet, dass sie die Konformität mit einem oder mehreren der folgenden Capability Statements deklarieren."
      ,"-str-logicalmodel": "Diese definieren Datenmodelle, die den von diesem Implementierungsleitfaden abgedeckten Bereich in geschäftsfreundlicheren Begriffen darstellen als die zugrunde liegenden FHIR-Ressourcen."
      ,"-str-abstractprofile": "Dies sind Profile für Ressourcen oder Datentypen, die Muster beschreiben, die von anderen Profilen verwendet werden, aber nicht direkt instanziiert werden können. D.h. Instanzen können Profilen entsprechen, die auf diesen abstrakten Profilen *basieren*, aber sie deklarieren keine Konformität mit den abstrakten Profilen selbst."
      ,"-ex-example": "Dies sind Beispielinstanzen, die zeigen, wie Daten aussehen könnten, die von Systemen produziert und konsumiert werden, die mit diesem Implementierungsleitfaden konform sind."
      ,"-other": "Dies sind Ressourcen, die in diesem Implementierungsleitfaden verwendet werden, die in keine der anderen Kategorien passen."
    },
    "rows": [
      { "p":1, "gid":"-dyn-capabilitystatement", "g":"Verhalten: CapabilityStatements", "n":"MII CPS Symptom CapabilityStatement", "i":"mii-cps-symptom-capabilitystatement", "t":"CapabilityStatement", "u":"CapabilityStatement-mii-cps-symptom-capabilitystatement.html", "r":"CapabilityStatement/mii-cps-symptom-capabilitystatement", "d":"<p>Das vorliegende CapabilityStatement beschreibt alle verpflichtenden Interaktionen die ein konformes System unterstützen muss, um das Modul Symptom/klinischer Phänotyp der Medizininformatik Initiative zu implementieren.</p>" },
      { "p":2, "gid":"-str-logicalmodel", "g":"Strukturen: Logische Modelle", "n":"MII LM Symptom", "i":"mii-lm-symptom", "t":"StructureDefinition", "u":"StructureDefinition-mii-lm-symptom.html", "r":"StructureDefinition/mii-lm-symptom", "d":"<p>Logische Repräsentation des Basismoduls Symptom/klinischer Phänotyp</p>" },
      { "p":3, "gid":"-str-abstractprofile", "g":"Strukturen: Abstrakte Profile", "n":"MII_PR_Symptom_Condition", "i":"mii-pr-symptom-condition", "t":"StructureDefinition", "u":"StructureDefinition-mii-pr-symptom-condition.html", "r":"StructureDefinition/mii-pr-symptom-condition", "d":"<p>Klinische Zustände, Probleme, Diagnosen oder andere Ereignisse und Situationen. Conditions können als Beschreibung von Krankheiten von Health Professionals dokumentiert sein. Conditions können im Rahmen einer Anamnese vom Patienten selber geäußert werden (Symptom).</p>" },
      { "p":3, "gid":"-str-abstractprofile", "g":"Strukturen: Abstrakte Profile", "n":"MII_PR_Symptom_Observation", "i":"mii-pr-symptom-observation", "t":"StructureDefinition", "u":"StructureDefinition-mii-pr-symptom-observation.html", "r":"StructureDefinition/mii-pr-symptom-observation", "d":"<p>Messungen oder Zuweisungen zu einem Patienten. Die meisten Beobachtungen sind einfache Entity/Value Paare, sie können aber auch komplex hierarchisch aufgebaut sein.</p>" },
      { "p":4, "gid":"-ex-example", "g":"Beispiel: Beispielinstanzen", "n":"Beispiel-Patient (synthetisch)", "i":"example", "t":"Patient", "u":"Patient-example.html", "r":"Patient/example", "d":"<p>Synthetischer Minimal-Patient, auf den die Beispiel-Observations dieses Moduls verweisen. Kein realer Patientenbezug.</p>" },
      { "p":4, "gid":"-ex-example", "g":"Beispiel: Beispielinstanzen", "n":"Beispiel-Patientin (synthetisch)", "i":"example-patient", "t":"Patient", "u":"Patient-example-patient.html", "r":"Patient/example-patient", "d":"<p>Synthetische Minimal-Patientin, auf die das Beispiel der Condition dieses Moduls verweist. Kein realer Patientenbezug.</p>" },
      { "p":4, "gid":"-ex-example", "g":"Beispiel: Beispielinstanzen", "n":"mii-exa-symptom-arachnodactyly", "i":"mii-exa-symptom-arachnodactyly", "t":"Observation", "u":"Observation-mii-exa-symptom-arachnodactyly.html", "r":"Observation/mii-exa-symptom-arachnodactyly", "d":"<p>Observation Phänotyp Arachnodactyly</p>" },
      { "p":4, "gid":"-ex-example", "g":"Beispiel: Beispielinstanzen", "n":"mii-exa-symptom-chestpain", "i":"mii-exa-symptom-chestpain", "t":"Observation", "u":"Observation-mii-exa-symptom-chestpain.html", "r":"Observation/mii-exa-symptom-chestpain", "d":"<p>Observation Symptom Chest Pain</p>" },
      { "p":4, "gid":"-ex-example", "g":"Beispiel: Beispielinstanzen", "n":"mii-exa-symptom-vitreoretinochoroidopathy", "i":"mii-exa-symptom-vitreoretinochoroidopathy", "t":"Condition", "u":"Condition-mii-exa-symptom-vitreoretinochoroidopathy.html", "r":"Condition/mii-exa-symptom-vitreoretinochoroidopathy", "d":"" },
      { "p":5, "gid":"-other", "g":"Sonstige", "n":"mii-param-symptom-manifest", "i":"mii-param-symptom-manifest", "t":"Parameters", "u":"Parameters-mii-param-symptom-manifest.html", "r":"Parameters/mii-param-symptom-manifest", "d":"" }
    ]
  },
  "en": {
    "labels": {
      "type":        "Type",
      "category":    "Category",
      "useGrouping": "Use grouping",
      "clearAll":      "Clear all",
      "linkToSection": "Link to this section",
      "headings":      "Headings",
      "headingsFull":  "Full",
      "headingsTitle": "Title",
      "headingsNone":  "None"
    },
    "groupDescriptions": {
      "-dyn-capabilitystatement": "The following artifacts define the specific capabilities that different types of systems are expected to have in order to comply with this implementation guide.  Systems conforming to this implementation guide are expected to declare conformance to one or more of the following capability statements."
      ,"-str-logicalmodel": "These define data models that represent the domain covered by this implementation guide in more business-friendly terms than the underlying FHIR resources."
      ,"-str-abstractprofile": "These are profiles on resources or data types that describe patterns used by other profiles but cannot be instantiated directly.  I.e. instances can conform to profiles *based* on these abstract profiles, but do not declare conformance to the abstract profiles themselves."
      ,"-ex-example": "These are example instances that show what data produced and consumed by systems conforming with this implementation guide might look like."
      ,"-other": "These are resources that are used within this implementation guide that do not fit into one of the other categories."
    },
    "rows": [
      { "p":1, "gid":"-dyn-capabilitystatement", "g":"Behavior: Capability Statements", "n":"MII CPS Symptom CapabilityStatement", "i":"mii-cps-symptom-capabilitystatement", "t":"CapabilityStatement", "u":"CapabilityStatement-mii-cps-symptom-capabilitystatement.html", "r":"CapabilityStatement/mii-cps-symptom-capabilitystatement", "d":"<p>Das vorliegende CapabilityStatement beschreibt alle verpflichtenden Interaktionen die ein konformes System unterstützen muss, um das Modul Symptom/klinischer Phänotyp der Medizininformatik Initiative zu implementieren.</p>" },
      { "p":2, "gid":"-str-logicalmodel", "g":"Structures: Logical Models", "n":"MII LM Symptom", "i":"mii-lm-symptom", "t":"StructureDefinition", "u":"StructureDefinition-mii-lm-symptom.html", "r":"StructureDefinition/mii-lm-symptom", "d":"<p>Logische Repräsentation des Basismoduls Symptom/klinischer Phänotyp</p>" },
      { "p":3, "gid":"-str-abstractprofile", "g":"Structures: Abstract Profiles", "n":"MII_PR_Symptom_Condition", "i":"mii-pr-symptom-condition", "t":"StructureDefinition", "u":"StructureDefinition-mii-pr-symptom-condition.html", "r":"StructureDefinition/mii-pr-symptom-condition", "d":"<p>Klinische Zustände, Probleme, Diagnosen oder andere Ereignisse und Situationen. Conditions können als Beschreibung von Krankheiten von Health Professionals dokumentiert sein. Conditions können im Rahmen einer Anamnese vom Patienten selber geäußert werden (Symptom).</p>" },
      { "p":3, "gid":"-str-abstractprofile", "g":"Structures: Abstract Profiles", "n":"MII_PR_Symptom_Observation", "i":"mii-pr-symptom-observation", "t":"StructureDefinition", "u":"StructureDefinition-mii-pr-symptom-observation.html", "r":"StructureDefinition/mii-pr-symptom-observation", "d":"<p>Messungen oder Zuweisungen zu einem Patienten. Die meisten Beobachtungen sind einfache Entity/Value Paare, sie können aber auch komplex hierarchisch aufgebaut sein.</p>" },
      { "p":4, "gid":"-ex-example", "g":"Example: Example Instances", "n":"Beispiel-Patient (synthetisch)", "i":"example", "t":"Patient", "u":"Patient-example.html", "r":"Patient/example", "d":"<p>Synthetischer Minimal-Patient, auf den die Beispiel-Observations dieses Moduls verweisen. Kein realer Patientenbezug.</p>" },
      { "p":4, "gid":"-ex-example", "g":"Example: Example Instances", "n":"Beispiel-Patientin (synthetisch)", "i":"example-patient", "t":"Patient", "u":"Patient-example-patient.html", "r":"Patient/example-patient", "d":"<p>Synthetische Minimal-Patientin, auf die das Beispiel der Condition dieses Moduls verweist. Kein realer Patientenbezug.</p>" },
      { "p":4, "gid":"-ex-example", "g":"Example: Example Instances", "n":"mii-exa-symptom-arachnodactyly", "i":"mii-exa-symptom-arachnodactyly", "t":"Observation", "u":"Observation-mii-exa-symptom-arachnodactyly.html", "r":"Observation/mii-exa-symptom-arachnodactyly", "d":"<p>Observation Phänotyp Arachnodactyly</p>" },
      { "p":4, "gid":"-ex-example", "g":"Example: Example Instances", "n":"mii-exa-symptom-chestpain", "i":"mii-exa-symptom-chestpain", "t":"Observation", "u":"Observation-mii-exa-symptom-chestpain.html", "r":"Observation/mii-exa-symptom-chestpain", "d":"<p>Observation Symptom Chest Pain</p>" },
      { "p":4, "gid":"-ex-example", "g":"Example: Example Instances", "n":"mii-exa-symptom-vitreoretinochoroidopathy", "i":"mii-exa-symptom-vitreoretinochoroidopathy", "t":"Condition", "u":"Condition-mii-exa-symptom-vitreoretinochoroidopathy.html", "r":"Condition/mii-exa-symptom-vitreoretinochoroidopathy", "d":"" },
      { "p":5, "gid":"-other", "g":"Other", "n":"mii-param-symptom-manifest", "i":"mii-param-symptom-manifest", "t":"Parameters", "u":"Parameters-mii-param-symptom-manifest.html", "r":"Parameters/mii-param-symptom-manifest", "d":"" }
    ]
  }
};
