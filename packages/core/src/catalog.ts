/**
 * Core domain types. The catalog is the security and filter layer:
 * only the tables/columns the user exposed, under friendly names.
 * Nothing here knows about any specific database.
 */

export type DatabaseKind = "postgres" | "mysql" | "sqlite";

/** A column exposed by a catalog: friendly name hides the raw one. */
export interface ExposedColumn {
  /** Name the report engine (and the AI) sees. */
  name: string;
  /** Raw column name in the source database. */
  rawName: string;
  /** Generic type family, e.g. "text" | "number" | "integer" | "boolean" | "date" | "datetime". */
  type: string;
  nullable: boolean;
}

/** A table exposed by a catalog, under a friendly name. */
export interface ExposedTable {
  name: string;
  rawName: string;
  columns: ExposedColumn[];
}

/** The security + filter layer between a database and the report engine. */
export interface Catalog {
  id: string;
  name: string;
  /** Friendly schema surface — the only thing queries may reference. */
  tables: ExposedTable[];
}

/** Connection metadata for a catalog's data source. Credentials never live in the Catalog. */
export interface DataSource {
  id: string;
  catalogId: string;
  kind: DatabaseKind;
  host: string;
  port: number;
  database: string;
}

/** Result of executing a compiled query against the real data source. */
export interface QueryResult {
  columns: string[];
  rows: unknown[][];
  rowCount: number;
}
