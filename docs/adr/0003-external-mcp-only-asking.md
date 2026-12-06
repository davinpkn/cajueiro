# Reports are asked only through external MCP clients

Cajueiro never runs an LLM. The report loop (understand question → write Kysely → iterate in the REPL → finalize) is driven by the connected AI client — pi, Claude Desktop, any MCP client — using the MCP tools cajueiro exposes. The web app is an admin console only.

We chose this over a built-in chat/agent (server-side LLM keys, model cost, provider lock-in) and over letting the browser talk to databases directly (credentials, CORS, security). Consequence: cajueiro has no LLM configuration surface at all, and the quality of reports depends on the client's model.
