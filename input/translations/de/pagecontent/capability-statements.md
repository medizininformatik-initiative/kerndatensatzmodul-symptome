<!-- markdownlint-disable MD041 -->

### CapabilityStatement

Um eine dezentrale Datenauswertung mittels des Deutschen Forschungsdatenportals
für Gesundheit der Medizininformatik-Initiative zu ermöglichen, MUSS die
[capabilities-Interaktion](https://www.hl7.org/fhir/R4/http.html#capabilities)
unterstützt werden, sodass durch den FHIR-Server unter
```[BASE_URL]/metadata``` ein CapabilityStatement exponiert wird. Innerhalb
dieses CapabilityStatement MUSS angegeben werden, welche Profile inkl. Version
sowie welche Suchparameter unterstützt werden.

Nachfolgend wird aufgelistet, welche Inhalte verpflichtend im
CapabilityStatement angegeben werden MÜSSEN. Darüber hinaus MUSS eine
Konformität zu dem nachfolgenden CapabilityStatement in der jeweiligen
CapabilityStatement Instanz unter
[```CapabilityStatement.instantiates```](https://www.hl7.org/fhir/R4/capabilitystatement-definitions.html#CapabilityStatement.instantiates)
angegeben werden.

Canonical:
```https://www.medizininformatik-initiative.de/fhir/modul-symptom/CapabilityStatement/metadata```

> Das CapabilityStatement
> dieses Moduls mit allen verpflichtenden Interaktionen, Profilen und
> Suchparametern:
> **[MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html)**
{: .ig-highlight .ig-highlight-blue}
