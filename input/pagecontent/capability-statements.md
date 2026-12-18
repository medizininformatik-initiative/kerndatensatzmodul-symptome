<!-- markdownlint-disable MD041 -->

### CapabilityStatement

To enable decentralized data analysis by means of the German Portal for
Medical Research Data (FDPG) of the Medical Informatics Initiative, the
[capabilities interaction](https://www.hl7.org/fhir/R4/http.html#capabilities)
MUST be supported, so that the FHIR server exposes a CapabilityStatement at
```[BASE_URL]/metadata```. Within this CapabilityStatement it MUST be stated
which profiles including their versions, and which search parameters, are
supported.

The contents that MUST be stated in the CapabilityStatement are listed below.
In addition, conformance to the following CapabilityStatement MUST be declared
in the respective CapabilityStatement instance under
[```CapabilityStatement.instantiates```](https://www.hl7.org/fhir/R4/capabilitystatement-definitions.html#CapabilityStatement.instantiates).

Canonical:
```https://www.medizininformatik-initiative.de/fhir/modul-symptom/CapabilityStatement/metadata```

> This module's
> CapabilityStatement with all mandatory interactions, profiles and search
> parameters:
> **[MII CPS Symptom CapabilityStatement](CapabilityStatement-mii-cps-symptom-capabilitystatement.html)**
{: .ig-highlight .ig-highlight-blue}

The CapabilityStatement lists the two abstract profiles of this module as
supported profiles. Since no instance can use an abstract profile directly, this
means that a server SHALL support resources that meet the constraints of these
profiles. The server's own CapabilityStatement lists the concrete profiles it
supports, see [Abstract profiles](profiles.html#abstract-profiles).
