# Estonia Public Procurement Contracts (2017–present)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.21455919.svg)](https://doi.org/10.5281/zenodo.21455919)

A **living** [Frictionless Fiscal Data Package](https://specs.frictionlessdata.io/fiscal-data-package/)
of awarded public procurement contracts in Estonia from **2017 onward**, published by
**[Nimistu MTÜ](https://nimistu.ee)** — an Estonian non-profit operating public-registry
transparency infrastructure.

Each row is one awarded supplier on a public procurement contract. Every supplier is
**cross-referenced with the Estonian Business Register (äriregister)** — the value this
dataset adds over the raw procurement feed. The dataset is regenerated from the
register's daily-updated data, so new awards appear continuously.

## At a glance

| | |
|---|---|
| Rows (one per awarded supplier) | **82,898** |
| Contracting authorities | **2,762** |
| Total disclosed value, each award counted once | **≈ €32.4 billion** |
| Rows matched to äriregister | **76,662 (92%)** |
| Coverage | 2017 → present (ongoing; 2017 is partial) |
| Currency | EUR |
| License | CC-BY-SA-4.0 |

Figures as of 2026-12-22. Rows by year of award: 2017 - 3,275 (partial) · 2018 - 8,157 · 2019 - 9,339 ·
2020 - 10,056 · 2021 - 10,286 · 2022 - 9,940 · 2023 - 10,414 · 2024 - 7,121 · 2025 - 7,809 · 2026 - 6,501 and counting.

## Scope

- **All public buyers** — state agencies, local governments, foundations and other
  contracting authorities that publish in the Estonian procurement register.
- **Awarded contracts only** (contract-award notices), one row per winning supplier.
- **Two eras** — from 2024 the eForms feed carries full field coverage (procedure type,
  number of tenders, register reference). 2017–2023 comes mostly from the older TED-format
  feed, where those columns and `source_url` are empty. The feed starts with notices published
  in September 2017, so 2017 is partial. No end date; new awards are added as they are published.
- **Value-disclosed only** — only awards that publish a contract value are included.
  Awards without a disclosed value are excluded here (they remain browsable on nimistu.ee).

## Sources & methodology

1. **Estonian Public Procurement Register** (riigihangete register,
   [riigihanked.riik.ee](https://riigihanked.riik.ee)) — the authoritative source. Nimistu ingests the
   register's open-data contract-award feed (eForms format, and TED format for older years) daily.
2. **Estonian Business Register** (äriregister, [ariregister.rik.ee](https://ariregister.rik.ee)) — each
   winning supplier's registry code is matched to its current business-register entry;
   `winner_in_ariregister` and `winner_status` carry the result.

The package is generated from Nimistu's `procurements` table with
[`scripts/export.sql`](scripts/export.sql) and validated with
[`frictionless`](https://framework.frictionlessdata.io/) before each release:

```bash
frictionless validate datapackage.json
```

## Fields

See [`datapackage.json`](datapackage.json) for the full Table Schema. Key fields:

| Field | Description |
|---|---|
| `notice_id` | Contract-folder identifier (UUID) from the register; for older rows an identifier assigned by Nimistu (`ted-…`) |
| `register_number` | Public reference number on riigihanked.riik.ee |
| `buyer_name`, `buyer_reg_code` | Contracting authority (fiscal *payer*) |
| `winner_name`, `winner_reg_code` | Awarded supplier (fiscal *payee*) |
| `winner_in_ariregister`, `winner_status` | äriregister cross-reference |
| `amount`, `currency` | Awarded contract value (fiscal *measure*) |
| `award_date` | Contract award / notice date |
| `cpv_main`, `cpv_all` | Common Procurement Vocabulary classification |
| `procedure_type`, `procedure_label` | Procurement procedure (open, restricted, …) |
| `bidder_count` | Number of tenders received |
| `source_url` | Link to the procurement in the register |

## Known limitations

- **Value coverage** — only awards with a disclosed value are included. Treat the count
  and total as a lower bound on total procurement activity.
- **Notice-level attributes** — `register_number`, `procedure_type` and `source_url` are
  captured at the procurement (notice) level and apply to all winner rows of that notice;
  for multi-lot procurements they describe the procurement, not the individual lot.
- **Award date** — taken from the contract-award notice; the register's own `AwardDate`
  field is a placeholder in the source feed and is not used.
- **Foreign suppliers** — suppliers without an Estonian registry entry are unmatched
  (`winner_in_ariregister = false`); their registry code is the foreign identifier as
  published.
- **Do not sum `amount` over all rows** — when an award has several winners, the amount of
  the award is usually repeated on each winner's row. Count each award once, for example by
  `buyer_reg_code` + `title` + `amount`.
- **Framework agreements** — the amount is often the maximum value of the agreement, not
  money spent. This is why 2023 stands out: a few defence framework agreements are worth
  hundreds of millions of euros each.
- **Repeats in 2017–2023** — the older feed published the same award many times. Rows with the
  same buyer, title, amount, supplier and award date are collapsed into one.
- **Amounts are as published** — the register contains some typing errors. One contract
  published as €7.98 billion (Rahumäe tee, Tallinn, 2022) is left out; other unusual values
  are kept, so check them at the source.
- **Private suppliers** — where the register gave a person's personal code as the supplier
  code, `winner_reg_code` is empty.

## Update frequency

Living dataset. The underlying register data refreshes daily; this package is
regenerated and re-published on a recurring schedule. The `version` and `created` fields
in `datapackage.json` record each release.

## License & attribution

Released under [Creative Commons Attribution-ShareAlike 4.0](https://creativecommons.org/licenses/by-sa/4.0/)
(CC-BY-SA-4.0). See [`LICENSE`](LICENSE).

**Attribution is required.** Under CC-BY-SA-4.0, any use, republication or derivative —
including hosting on a third-party portal — must credit **Nimistu MTÜ** with a link to
**[nimistu.ee](https://nimistu.ee)** and keep the same licence. Please use:

> Estonia Public Procurement Contracts — [Nimistu MTÜ](https://nimistu.ee), derived from the
> Estonian Public Procurement Register and the Estonian Business Register. CC-BY-SA-4.0.

HTML for web display:

```html
Source: <a href="https://nimistu.ee">Nimistu MTÜ</a> · CC-BY-SA-4.0
```

## Citation

Archived on Zenodo with a citable DOI. The **concept DOI** below always resolves to the
latest version:

**DOI: [10.5281/zenodo.21455919](https://doi.org/10.5281/zenodo.21455919)**

> Nimistu MTÜ (2026). *Estonia Public Procurement Contracts (2017–present)* [Data set].
> Zenodo. https://doi.org/10.5281/zenodo.21455919

## Contact

Nimistu MTÜ · [info@nimistu.ee](mailto:info@nimistu.ee) · [nimistu.ee](https://nimistu.ee)

## Update history

- **2026-12-22** — coverage extended back to 2017; personal codes of private suppliers removed.
- **2026-05-25** — initial release; live coverage 2024-01-01 onward, value-disclosed.
