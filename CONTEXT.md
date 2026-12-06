# Cajueiro — Glossary

Self-hosted platform where users register data catalogs and component catalogs, and use MCP to generate AI reports rendered with json-render.

## Terms

- **Cajueiro** — the platform itself. Self-hosted, multi-user.
- **Catalog** — the security and filter layer between a database and the report engine. Exposes only the tables and columns the user chose, under friendly names that hide raw schema. Queries never see anything outside the catalog.
- **Data source** — a SQL database a catalog points to.
- **Generic query** — a Kysely query built in the report REPL against the catalog's friendly schema, compiled by cajueiro to the target database's dialect.
- **Fake catalog** — the in-memory database that mirrors the catalog's friendly schema inside the REPL; the AI builds queries against it, never against the real database.
- **Report REPL** — the sandboxed JavaScript environment where the AI composes Kysely queries against the fake catalog.
- **Sanity checks** — validation applied to the compiled SQL before execution: catalog-surface-only identifiers, read-only, limits.
- **Component catalog** — registered UI building blocks available for rendering reports: json-render built-in components plus user-defined component/action schemas (config-only, no custom code in v1).
- **Live report** — a stored, finished query that re-executes on an interval and re-renders; viewed as a shared page.
- **Viewer** — the web page that renders a live report, fed by server-side refresh over SSE.
- **Viewer token** — signed, expiring URL credential that grants access to a viewer page without login.
- **Report** — an AI-generated answer to a user question about cataloged data, rendered as UI.
- **MCP** — the Model Context Protocol server cajueiro exposes. External AI clients (pi, Claude Desktop, ...) connect and drive the report loop with their own model; cajueiro never runs an LLM itself.
