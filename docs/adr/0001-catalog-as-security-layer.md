# Catalog as security and filter layer

The catalog is not a schema dump — it is the security boundary between a database and the report engine. Users expose only chosen tables and columns under friendly names that hide raw schema; queries never see anything outside the catalog.

We chose this over direct schema access (raw names, full surface) and over row-level-security schemes (DB-dependent, leaks structure). Friendly names mean the same logical model can sit on postgres, mysql, or sqlite, and DB migration does not break report queries.
