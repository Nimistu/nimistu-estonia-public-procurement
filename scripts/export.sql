-- Estonia public procurement (2017-present, live).
-- Value-disclosed awarded contracts (all public buyers), one row per winner.
-- 2024 onward: eForms feed with full field coverage. 2017-2023: mostly the older
-- TED-format feed, where exact repeats of the same award are collapsed.
-- supplier_code_public() blanks personal codes of private suppliers.
-- Source: nimistu `procurements` table (riigihanke register open data),
-- winner cross-referenced to the Estonian Business Register (ariregister).
-- Same query as https://nimistu.ee/api/opendata/procurement

