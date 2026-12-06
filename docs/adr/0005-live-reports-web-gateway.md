# Live reports through a web-server gateway

"Live" reports are viewer pages hosted by cajueiro's web server: an MCP tool stores the finished query and returns a signed viewer URL; the page subscribes over SSE while the server re-runs the pipeline (compile → sanity-check → execute) on the user's database at a fixed interval, re-rendering with json-render client-side.

Direct browser-to-database refresh was rejected (credentials would leave the server; CORS/security). MCP-driven refresh was rejected (depends on the client re-asking; not live in a browser). Viewer access is by signed URL with configurable expiry — shared dashboards, no login required.
