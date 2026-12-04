import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const rootDir = path.resolve(__dirname, '..');
const exercisesDir = path.join(rootDir, 'ejercicios');
const outFile = path.join(rootDir, 'src', 'data', 'exercises.generated.json');

function extractMermaid(markdown) {
  const match = markdown.match(/```mermaid\s*([\s\S]*?)```/i);
  return match ? match[1].trim() : '';
}

function extractTables(estructuraSql) {
  const matches = [...estructuraSql.matchAll(/CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?([a-zA-Z0-9_."]+)/gi)];
  return matches.map((m) => m[1].replace(/"/g, ''));
}

function main() {
  if (!fs.existsSync(exercisesDir)) {
    console.warn('No existe la carpeta ejercicios/');
    fs.mkdirSync(path.dirname(outFile), { recursive: true });
    fs.writeFileSync(outFile, '[]', 'utf-8');
    return;
  }

  const dirs = fs
    .readdirSync(exercisesDir, { withFileTypes: true })
    .filter((d) => d.isDirectory())
    .map((d) => d.name)
    .sort();

  const exercises = [];

  for (const dirName of dirs) {
    const fullDir = path.join(exercisesDir, dirName);
    const metaPath = path.join(fullDir, 'meta.json');
    const estructuraPath = path.join(fullDir, 'estructura.sql');
    const operacionesPath = path.join(fullDir, 'operaciones.sql');
    const readmePath = path.join(fullDir, 'README.md');

    if (!fs.existsSync(metaPath) || !fs.existsSync(estructuraPath) || !fs.existsSync(operacionesPath)) {
      console.warn(`Saltando ${dirName}: faltan archivos requeridos`);
      continue;
    }

    const meta = JSON.parse(fs.readFileSync(metaPath, 'utf-8'));
    const estructuraSql = fs.readFileSync(estructuraPath, 'utf-8');
    const operacionesSql = fs.readFileSync(operacionesPath, 'utf-8');
    const readmeMd = fs.existsSync(readmePath) ? fs.readFileSync(readmePath, 'utf-8') : '';
    const mermaid = extractMermaid(readmeMd);
    const tables = extractTables(estructuraSql);

    exercises.push({
      ...meta,
      slug: dirName,
      tables,
      tableCount: tables.length,
      mermaid,
      estructuraSql,
      operacionesSql,
      readmeMd,
    });
  }

  exercises.sort((a, b) => a.id - b.id);
  fs.mkdirSync(path.dirname(outFile), { recursive: true });
  fs.writeFileSync(outFile, JSON.stringify(exercises, null, 2), 'utf-8');
  console.log(`Generado ${outFile} con ${exercises.length} ejercicios.`);
}

main();
