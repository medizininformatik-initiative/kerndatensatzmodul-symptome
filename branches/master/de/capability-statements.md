# CapabilityStatements - MII IG Symptom v2027.0.0

## CapabilityStatements

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

### CapabilityStatement

Um eine dezentrale Datenauswertung mittels des Deutschen Forschungsdatenportals für Gesundheit der Medizininformatik-Initiative zu ermöglichen, MUSS die [capabilities-Interaktion](https://www.hl7.org/fhir/R4/http.html#capabilities) unterstützt werden, sodass durch den FHIR-Server unter `[BASE_URL]/metadata` ein CapabilityStatement exponiert wird. Innerhalb dieses CapabilityStatement MUSS angegeben werden, welche Profile inkl. Version sowie welche Suchparameter unterstützt werden.

Nachfolgend wird aufgelistet, welche Inhalte verpflichtend im CapabilityStatement angegeben werden MÜSSEN. Darüber hinaus MUSS eine Konformität zu dem nachfolgenden CapabilityStatement in der jeweiligen CapabilityStatement Instanz unter [`CapabilityStatement.instantiates`](https://www.hl7.org/fhir/R4/capabilitystatement-definitions.html#CapabilityStatement.instantiates) angegeben werden.

Canonical: `https://www.medizininformatik-initiative.de/fhir/modul-symptom/CapabilityStatement/metadata`

> Das CapabilityStatement dieses Moduls mit Interaktionen, Profilen und Suchparametern, jeweils gekennzeichnet als SHALL, SHOULD oder MAY: **[MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.md)**

Das CapabilityStatement führt die beiden abstrakten Profile dieses Moduls als unterstützte Profile auf. Da keine Instanz ein abstraktes Profil direkt verwenden kann, bedeutet das: Ein Server MUSS Ressourcen unterstützen, die die Vorgaben dieser Profile erfüllen. Das CapabilityStatement des Servers führt die konkreten Profile auf, die er unterstützt, siehe [Abstrakte Profile](profiles.md#abstrakte-profile).

Verpflichtend (SHALL) sind nur die Suchparameter, die allgemein zum Auffinden von Symptomen benötigt werden. Der Suchparameter `body-site` für Observation ist empfohlen (SHOULD). Er ist nicht Teil von FHIR R4, sondern wird vom [Meta-Modul](https://medizininformatik-initiative.github.io/kerndatensatz-meta/2027.0.0/de/SearchParameter-mii-sp-meta-observation-bodysite.html) definiert und muss auf dem Server geladen sein. Beispiele zeigt die Seite [Symptome finden und auswerten](symptom-search.md).

