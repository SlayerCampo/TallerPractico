import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { PGlite } from '@electric-sql/pglite';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const rootDir = path.resolve(__dirname, '..');
const exercisesDir = path.join(rootDir, 'ejercicios');

async function validateExercise(dirName) {
  const fullDir = path.join(exercisesDir, dirName);
  const meta = JSON.parse(fs.readFileSync(path.join(fullDir, 'meta.json'), 'utf-8'));
  const estructuraSql = fs.readFileSync(path.join(fullDir, 'estructura.sql'), 'utf-8');
  const operacionesSql = fs.readFileSync(path.join(fullDir, 'operaciones.sql'), 'utf-8');
  const readmeMd = fs.readFileSync(path.join(fullDir, 'README.md'), 'utf-8');

  const errors = [];
  const warnings = [];

  if (!/```mermaid[\s\S]*?erDiagram[\s\S]*?```/i.test(readmeMd)) {
    errors.push('README.md no contiene un bloque mermaid erDiagram');
  }

  const db = new PGlite();
  try {
    await db.exec(estructuraSql);
    await db.exec(operacionesSql);
    await db.exec(`SET search_path TO ${meta.schema};`);

    const tablesRes = await db.query(
      `SELECT table_name FROM information_schema.tables WHERE table_schema = $1 AND table_type = 'BASE TABLE' ORDER BY table_name`,
      [meta.schema]
    );

    const tables = tablesRes.rows.map((r) => r.table_name);
    if (tables.length === 0) {
      errors.push(`No se crearon tablas en el esquema ${meta.schema}`);
    }

    for (const table of tables) {
      const countRes = await db.query(`SELECT COUNT(*)::int AS total FROM "${meta.schema}"."${table}"`);
      const total = countRes.rows[0].total;
      if (total < 5) {
        errors.push(`Tabla ${table} tiene solo ${total} registros (mínimo 5)`);
      }
    }

    if (!Array.isArray(meta.queries) || meta.queries.length !== 5) {
      errors.push(`meta.json debe tener exactamente 5 consultas (tiene ${meta.queries?.length ?? 0})`);
    } else {
      for (const q of meta.queries) {
        try {
          const res = await db.query(q.sql);
          if (res.rows.length === 0) {
            warnings.push(`Consulta ${q.id} (${q.title}) devolvió 0 filas`);
          }
        } catch (err) {
          errors.push(`Consulta ${q.id} falló: ${err.message}`);
        }
      }
    }

    return { dirName, id: meta.id, tables: tables.length, errors, warnings };
  } catch (err) {
    errors.push(`Error ejecutando SQL: ${err.message}`);
    return { dirName, id: meta.id, tables: 0, errors, warnings };
  } finally {
    await db.close();
  }
}

async function main() {
  const dirs = fs
    .readdirSync(exercisesDir, { withFileTypes: true })
    .filter((d) => d.isDirectory())
    .map((d) => d.name)
    .sort();

  let hasErrors = false;
  console.log(`\nValidando ${dirs.length} ejercicios en PostgreSQL (PGlite)...\n`);

  for (const dir of dirs) {
    const result = await validateExercise(dir);
    if (result.errors.length > 0) {
      hasErrors = true;
      console.log(`❌ [${String(result.id).padStart(2, '0')}] ${result.dirName}`);
      for (const e of result.errors) console.log(`     ERROR: ${e}`);
    } else {
      console.log(`✅ [${String(result.id).padStart(2, '0')}] ${result.dirName} (${result.tables} tablas, 5/5 consultas OK)`);
    }
    for (const w of result.warnings) {
      console.log(`     WARN: ${w}`);
    }
  }

  console.log('');
  if (hasErrors) {
    process.exit(1);
  }
  console.log('🎉 Todos los ejercicios pasaron la validación PostgreSQL con cero errores.');
}

main();
