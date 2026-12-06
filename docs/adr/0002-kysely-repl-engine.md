# Kysely REPL as the report engine

The AI never writes SQL strings. It writes Kysely query-builder code in a sandboxed JavaScript REPL against a fake catalog (in-memory, friendly schema, synthetic seed rows), iterates until the query is correct, then cajueiro compiles it per-dialect, runs sanity checks on the compiled SQL, and executes it on the user's database.

Rejected: free-form SQL generation (string injection surface, dialect mess) and arbitrary code execution against real sources (the security problem we refused to reopen). Kysely gives structure and per-dialect compilation; the fake catalog gives the model a safe place to test semantics before touching real data. Compile → sanity-check → execute keeps validation airtight: catalog-surface-only identifiers, read-only enforcement, row and time limits, applied to compiled SQL on every run.
