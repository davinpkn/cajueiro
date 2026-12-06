# Config-only component catalog in v1

Users extend the component catalog with zod schemas (props, actions, validation) over the json-render built-ins — never custom React code in v1.

Custom components mean a bundling pipeline, sandboxing, CSP, and versioning for AI-generated UI — an extension system's worth of work, on top of the SQL-safety problem. The schema seam is designed now so uploaded components can land later without rework. Component catalogs are scoped per data catalog.
