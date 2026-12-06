import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";
import { z } from "zod";

const server = new McpServer(
  { name: "cajueiro", version: "0.0.1" },
  {
    capabilities: {
      tools: {},
    },
  },
);

// Skeleton tool — the report engine (REPL, compile, sanity-check, execute)
// lands in @cajueiro/core and is exposed here.
server.registerTool(
  "catalog_list",
  {
    title: "List catalogs",
    description: "List the data catalogs this cajueiro deployment exposes.",
    inputSchema: { max: z.number().optional() },
  },
  async ({ max }) => {
    return {
      content: [{ type: "text" as const, text: JSON.stringify({ catalogs: [], max: max ?? 50 }) }],
    };
  },
);

const transport = new StdioServerTransport();
await server.connect(transport);
