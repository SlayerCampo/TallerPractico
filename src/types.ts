export interface ExerciseQuery {
  id: string;
  type: string;
  title: string;
  description: string;
  sql: string;
}

export interface Exercise {
  id: number;
  slug: string;
  title: string;
  subtitle: string;
  category: string;
  schema: string;
  summary: string;
  normalization: string[];
  queries: ExerciseQuery[];
  tables: string[];
  tableCount: number;
  mermaid: string;
  estructuraSql: string;
  operacionesSql: string;
  readmeMd: string;
}

export interface QueryResult {
  fields: string[];
  rows: Record<string, unknown>[];
  durationMs: number;
  rowCount: number;
}
