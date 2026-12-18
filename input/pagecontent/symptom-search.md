<!-- markdownlint-disable MD041 -->

> This page shows how to
> find and analyze symptoms that are documented with precoordinated or
> postcoordinated SNOMED CT codes, using chest pain as the example. The modeling
> is described under
> [Precoordinated and postcoordinated symptoms](profiles.html#precoordinated-and-postcoordinated-symptoms).
{: .ig-highlight .ig-highlight-blue}

### Two variants of the same symptom

#### Precoordinated

One code contains the symptom and the body site
([full example](Observation-mii-exa-symptom-chestpain-precoordinated.html)):

{% fragment Observation/mii-exa-symptom-chestpain-precoordinated JSON EXCEPT:code|value|bodySite|component %}

#### Postcoordinated (recommended)

The symptom and the body site are given separately. The original precoordinated
code is kept as a second `Coding` ([full example](Observation-mii-exa-symptom-chestpain.html)):

{% fragment Observation/mii-exa-symptom-chestpain JSON EXCEPT:code|value|bodySite|component %}

### Searching with the FHIR API

The search for a specific symptom combines the LOINC code for "Symptom" with the
SNOMED CT code (URLs are shown without percent-encoding). For the precoordinated
code:

```
GET [base]/Observation?code-value-concept=http://loinc.org|75325-1$http://snomed.info/sct|29857009
```

For the postcoordinated form, the search parameter `body-site` adds the body site:

```
GET [base]/Observation?code-value-concept=http://loinc.org|75325-1$http://snomed.info/sct|22253000&body-site=http://snomed.info/sct|51185008
```

| Search | Precoordinated | Postcoordinated with original code | Postcoordinated only |
|--------|----------------|------------------------------------|----------------------|
| `29857009` Chest pain | found | found | **not found** |
| `22253000` Pain | **not found** | found | found, but so is pain at any other body site |
| `22253000` Pain with `body-site` `51185008` Thorax | **not found** | found | found |

Together, the first and the last search find all three variants. Please note:

- **Keep the original code.** It makes postcoordinated data findable with the same
  simple search.
- **`body-site` is defined by the MII.** FHIR R4 has no
  [search parameter](https://hl7.org/fhir/R4/observation.html#search) for
  `Observation.bodySite`. The Meta module of the core data set provides
  [one](https://medizininformatik-initiative.github.io/kerndatensatz-meta/2027.0.0/en/SearchParameter-mii-sp-meta-observation-bodysite.html),
  which has to be loaded on the server. Without it, the body site has to be
  evaluated after retrieval.
- **These searches match exact codes only.** More specific symptoms or body sites
  are not found. The next section shows how to include them.
- **Always include `Observation.code`.** A search for the value alone also returns
  absent symptoms (LOINC `111551-8`).

### Including more specific concepts with SNOMED CT

SNOMED CT defines chest pain (`29857009`) as pain with the finding site thorax
(`51185008`). This definition connects the two variants, and a terminology server
can evaluate it with the Expression Constraint Language (ECL):

| Purpose | ECL expression | Concepts |
|---------|----------------|----------|
| A: chest pain and its subtypes | `<< 22253000 : 363698007 = << 51185008` | 131 |
| B: pain and its subtypes | `<< 22253000` | 1334 |
| C: thorax and its parts | `<< 51185008` | 4089 |

The numbers refer to the SNOMED CT German Edition 20261115. In that version,
expression A returns the same concepts as `<< 29857009`.

**Step 1:** Expand the three expressions on a terminology server:

```
GET [terminology-server]/ValueSet/$expand?url=http://snomed.info/sct/11000274103/version/20261115?fhir_vs=ecl/[expression]
```

**Step 2:** Retrieve the symptoms:

```
GET [base]/Observation?code=http://loinc.org|75325-1&patient=[id]
```

**Step 3:** Select every Observation that meets one of these conditions:

- **Precoordinated:** a code in `valueCodeableConcept` is in A.
- **Postcoordinated:** a code in `valueCodeableConcept` is in B, **and** a code in
  `bodySite` is in C.

This finds all three variants and excludes, for example, a postcoordinated
headache. An Observation that meets both conditions counts once.

### Notes on analysis

- **Choose the scope deliberately.** A also contains more specific concepts such
  as breast pain and stable angina. If only the general symptom is of interest,
  use `29857009` alone instead of A.
- **State the SNOMED CT version.** The expansions change between versions.
- **Harmonize the variants.** The expression `29857009 . 363698007` returns the
  finding site of a precoordinated code, here `51185008`. Analyses by symptom and
  body site can then treat both variants alike.
- **Consider Conditions.** Symptoms that require long-term management can be
  documented as a
  [Condition](profiles.html#symptom-as-observation-or-condition). There, the code
  is in `Condition.code`, and `body-site` is a standard
  search parameter.
- **Servers with terminology support** can evaluate the hierarchy during the
  search with the [modifiers](https://hl7.org/fhir/R4/search.html#token) `:below` and `:in`. They also
  apply to `body-site`. Support is optional and varies:

```
GET [base]/Observation?code=http://loinc.org|75325-1&value-concept:below=http://snomed.info/sct|29857009
GET [base]/Observation?code=http://loinc.org|75325-1&value-concept:in=http://snomed.info/sct?fhir_vs=ecl/<<29857009
```
