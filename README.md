# Cajueiro

Self-hosted AI-report platform. Users register **data catalogs** (a security and filter layer over SQL databases: only the tables and columns they expose, under friendly names that hide raw schema) and **component catalogs** (json-render UI building blocks), then ask for reports through **MCP** — the connected AI client writes Kysely queries against a fake catalog, cajueiro compiles, sanity-checks, and executes them against the real database, rendering results as live dashboards.

## Architecture

```
AI client (pi, Claude Desktop, ...)
        │  MCP (streamable HTTP)
        ▼
┌─────────────────────────────── cajueiro ───────────────────────────────┐
│ apps/mcp       MCP server: catalog tools, report REPL, live reports    │
│ apps/web       Admin console (connections, catalogs, schemas, users)   │
│ packages/core  Engine: catalog model, REPL, Kysely compile,            │
│                sanity checks, per-dialect executors, live gateway      │
│ packages/db    Platform schema + SQL migrations (Postgres)             │
└────────────────────────────────────────────────────────────────────────┘
        │  execute (read-only, sanity-checked)
        ▼
user database (postgres / mysql / sqlite)
```

Key decisions — see `docs/adr/`:

- **0001** Catalog as security and filter layer
- **0002** Kysely REPL as the report engine (never raw SQL strings)
- **0003** Reports asked only through external MCP clients; no LLM inside cajueiro
- **0004** Config-only component catalog in v1
- **0005** Live reports through a web-server gateway (SSE, signed viewer URLs)

Glossary: `CONTEXT.md`.

## Stack

- **Nub** — TypeScript-native Node runtime + package manager (no bun, no build step)
- **Postgres** — platform database
- **@modelcontextprotocol/sdk** — MCP server
- **Kysely** — query builder (AI side and platform side)
- **json-render** — report rendering
- **Docker Compose** — deployment

## Development

Requires [Nix](https://nixos.org) for the nub runtime (see `nix/nub.nix`):

```sh
nix develop              # nub + node on PATH
nub install              # install workspaces (first run; then use nub install --frozen-lockfile)
nub run test             # node:test suite
nub run typecheck        # tsc across packages
nub run dev -r           # run every workspace's dev script
```

Or build/install nub standalone: `nix build .#default && ./result/bin/nub --version`.

## Status

Skeleton scaffold — architecture pinned, engine under construction.

## License

[MIT](LICENSE) © 2026 Davi de Oliveira Barbosa.
