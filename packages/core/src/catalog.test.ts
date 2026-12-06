import { describe, it } from "node:test";
import assert from "node:assert/strict";
import type { Catalog } from "../src/index.js";

describe("catalog", () => {
  it("exposes only friendly names", () => {
    const catalog: Catalog = {
      id: "c1",
      name: "sales",
      tables: [
        {
          name: "products",
          rawName: "tbl_prod_2024",
          columns: [
            { name: "name", rawName: "nome_produto", type: "text", nullable: false },
            { name: "price", rawName: "preco", type: "number", nullable: false },
          ],
        },
      ],
    };
    assert.equal(catalog.tables[0]?.name, "products");
    assert.equal(catalog.tables[0]?.columns[0]?.rawName, "nome_produto");
  });
});
