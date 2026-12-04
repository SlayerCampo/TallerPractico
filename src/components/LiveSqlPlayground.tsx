import { useEffect, useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import {
  Play,
  RotateCcw,
  Table2,
  Loader2,
  CheckCircle2,
  AlertTriangle,
  Sparkles,
  Clock,
  Terminal,
} from 'lucide-react';
import type { Exercise, QueryResult } from '../types';

interface LiveSqlPlaygroundProps {
  exercise: Exercise;
  status: 'idle' | 'loading' | 'ready' | 'error';
  initError: string | null;
  tableCounts: Record<string, number>;
  runQuery: (sql: string) => Promise<QueryResult>;
  resetDb: () => Promise<void>;
  initialSql?: string;
}

function formatCell(value: unknown): string {
  if (value === null || value === undefined) return 'NULL';
  if (value instanceof Date) return value.toISOString().slice(0, 10);
  if (typeof value === 'boolean') return value ? 'true' : 'false';
  if (typeof value === 'object') return JSON.stringify(value);
  return String(value);
}

export function LiveSqlPlayground({
  exercise,
  status,
  initError,
  tableCounts,
  runQuery,
  resetDb,
  initialSql,
}: LiveSqlPlaygroundProps) {
  const [sql, setSql] = useState(initialSql || exercise.queries[0]?.sql || '');
  const [activeQueryId, setActiveQueryId] = useState<string | null>(
    initialSql ? null : (exercise.queries[0]?.id ?? null)
  );
  const [result, setResult] = useState<QueryResult | null>(null);
  const [queryError, setQueryError] = useState<string | null>(null);
  const [running, setRunning] = useState(false);

  useEffect(() => {
    const nextSql = initialSql || exercise.queries[0]?.sql || '';
    setSql(nextSql);
    setActiveQueryId(initialSql ? null : (exercise.queries[0]?.id ?? null));
    setResult(null);
    setQueryError(null);
  }, [exercise.slug, initialSql]);

  const execute = async (sqlToRun: string) => {
    if (!sqlToRun.trim() || status !== 'ready') return;
    setRunning(true);
    setQueryError(null);
    try {
      const res = await runQuery(sqlToRun);
      setResult(res);
    } catch (err) {
      setResult(null);
      setQueryError(err instanceof Error ? err.message : String(err));
    } finally {
      setRunning(false);
    }
  };

  useEffect(() => {
    if (status === 'ready' && sql && !result && !queryError) {
      execute(sql);
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [status, exercise.slug]);

  const handlePickQuery = (id: string, querySql: string) => {
    setActiveQueryId(id);
    setSql(querySql);
    execute(querySql);
  };

  const handleInspectTable = (tableName: string) => {
    const q = `SELECT * FROM ${tableName} LIMIT 50;`;
    setActiveQueryId(`table:${tableName}`);
    setSql(q);
    execute(q);
  };

  const tableNames = Object.keys(tableCounts);

  return (
    <div className="space-y-5">
      {/* Status Bar */}
      <div className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/70 p-4 flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          {status === 'loading' && (
            <span className="inline-flex items-center gap-2 text-xs font-semibold text-indigo-600 dark:text-indigo-400">
              <Loader2 className="w-4 h-4 animate-spin" />
              Inicializando PostgreSQL (WASM) y poblando tablas...
            </span>
          )}
          {status === 'ready' && (
            <span className="inline-flex items-center gap-2 text-xs font-semibold text-emerald-700 dark:text-emerald-400">
              <CheckCircle2 className="w-4 h-4" />
              PostgreSQL 16 listo · Esquema <code className="font-mono">{exercise.schema}</code> ({tableNames.length} tablas cargadas)
            </span>
          )}
          {status === 'error' && (
            <span className="inline-flex items-center gap-2 text-xs font-semibold text-rose-600 dark:text-rose-400">
              <AlertTriangle className="w-4 h-4" />
              Error inicializando base de datos: {initError}
            </span>
          )}
        </div>

        <button
          type="button"
          onClick={resetDb}
          disabled={status === 'loading'}
          className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-medium border border-slate-200 dark:border-slate-700 hover:bg-slate-100 dark:hover:bg-slate-800 text-slate-700 dark:text-slate-200 transition-colors cursor-pointer disabled:opacity-50"
        >
          <RotateCcw className="w-3.5 h-3.5" />
          Reiniciar BD
        </button>
      </div>

      {/* Quick Table Explorer */}
      {tableNames.length > 0 && (
        <div className="space-y-2">
          <div className="text-xs font-semibold uppercase tracking-wider text-slate-500 dark:text-slate-400 flex items-center gap-1.5">
            <Table2 className="w-3.5 h-3.5" />
            Inspeccionar tablas pobladas (clic para ver registros)
          </div>
          <div className="flex flex-wrap gap-2">
            {tableNames.map((t) => {
              const active = activeQueryId === `table:${t}`;
              return (
                <button
                  key={t}
                  type="button"
                  onClick={() => handleInspectTable(t)}
                  className={`inline-flex items-center gap-2 px-3 py-1.5 rounded-xl text-xs font-mono transition-all cursor-pointer border ${
                    active
                      ? 'bg-cyan-600 text-white border-cyan-600 shadow-sm'
                      : 'bg-white dark:bg-slate-900 border-slate-200/80 dark:border-slate-800 text-slate-700 dark:text-slate-300 hover:border-cyan-400 dark:hover:border-cyan-500/60'
                  }`}
                >
                  <span>{t}</span>
                  <span
                    className={`px-1.5 py-0.5 rounded-md text-[10px] font-sans font-semibold ${
                      active
                        ? 'bg-white/20 text-white'
                        : 'bg-slate-100 dark:bg-slate-800 text-slate-500 dark:text-slate-400'
                    }`}
                  >
                    {tableCounts[t]} filas
                  </span>
                </button>
              );
            })}
          </div>
        </div>
      )}

      {/* 5 Business Queries */}
      <div className="space-y-2.5">
        <div className="text-xs font-semibold uppercase tracking-wider text-slate-500 dark:text-slate-400 flex items-center gap-1.5">
          <Sparkles className="w-3.5 h-3.5 text-indigo-500" />
          Las 5 Consultas de Negocio del Taller (ejecución en 1 clic)
        </div>
        <div className="grid sm:grid-cols-2 xl:grid-cols-3 gap-3">
          {exercise.queries.map((q, idx) => {
            const active = activeQueryId === q.id;
            return (
              <motion.button
                key={q.id}
                type="button"
                whileHover={{ y: -2 }}
                whileTap={{ scale: 0.99 }}
                onClick={() => handlePickQuery(q.id, q.sql)}
                className={`text-left p-4 rounded-2xl border transition-all cursor-pointer flex flex-col justify-between gap-2.5 ${
                  active
                    ? 'border-indigo-500 bg-indigo-50/70 dark:bg-indigo-500/15 shadow-sm'
                    : 'border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/60 hover:border-indigo-300 dark:hover:border-indigo-500/50'
                }`}
              >
                <div className="space-y-1.5">
                  <div className="flex items-center justify-between gap-2">
                    <span className="text-[10px] font-bold uppercase tracking-wider px-2 py-0.5 rounded-md bg-indigo-100 dark:bg-indigo-500/20 text-indigo-700 dark:text-indigo-300">
                      Q{idx + 1} · {q.type}
                    </span>
                    <Play className={`w-3.5 h-3.5 ${active ? 'text-indigo-600 dark:text-indigo-400' : 'text-slate-400'}`} />
                  </div>
                  <p className="text-xs font-bold text-slate-900 dark:text-white leading-snug">
                    {q.title}
                  </p>
                  <p className="text-[11px] text-slate-500 dark:text-slate-400 leading-relaxed">
                    {q.description}
                  </p>
                </div>
              </motion.button>
            );
          })}
        </div>
      </div>

      {/* Live SQL Editor */}
      <div className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/70 overflow-hidden shadow-xs">
        <div className="px-4 py-2.5 border-b border-slate-200/80 dark:border-slate-800/80 bg-slate-50/80 dark:bg-slate-900 flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2 text-xs font-semibold text-slate-700 dark:text-slate-200">
            <Terminal className="w-4 h-4 text-indigo-500" />
            Editor SQL PostgreSQL (puedes editar o escribir tus propias consultas)
          </div>
          <div className="flex items-center gap-2">
            <span className="text-[11px] text-slate-400 hidden sm:inline">Ctrl + Enter para ejecutar</span>
            <motion.button
              whileTap={{ scale: 0.96 }}
              type="button"
              onClick={() => execute(sql)}
              disabled={status !== 'ready' || running}
              className="inline-flex items-center gap-1.5 px-4 py-1.5 rounded-xl text-xs font-semibold bg-emerald-600 hover:bg-emerald-500 text-white shadow-sm transition-colors cursor-pointer disabled:opacity-50"
            >
              {running ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Play className="w-3.5 h-3.5" />}
              Ejecutar SQL
            </motion.button>
          </div>
        </div>

        <textarea
          value={sql}
          onChange={(e) => {
            setSql(e.target.value);
            setActiveQueryId(null);
          }}
          onKeyDown={(e) => {
            if ((e.ctrlKey || e.metaKey) && e.key === 'Enter') {
              e.preventDefault();
              execute(sql);
            }
          }}
          rows={5}
          spellCheck={false}
          className="w-full p-4 bg-slate-950 text-emerald-300 font-mono text-xs leading-relaxed focus:outline-none resize-y"
          placeholder="Escribe cualquier consulta PostgreSQL aquí..."
        />
      </div>

      {/* Results Table */}
      <AnimatePresence mode="wait">
        {queryError && (
          <motion.div
            key="error"
            initial={{ opacity: 0, y: 8 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0 }}
            className="rounded-2xl border border-rose-300 dark:border-rose-500/40 bg-rose-50 dark:bg-rose-950/30 p-4 text-xs text-rose-700 dark:text-rose-300 flex items-start gap-2.5"
          >
            <AlertTriangle className="w-4 h-4 shrink-0 mt-0.5" />
            <div>
              <p className="font-bold">Error en la consulta SQL</p>
              <p className="font-mono mt-1">{queryError}</p>
            </div>
          </motion.div>
        )}

        {result && !queryError && (
          <motion.div
            key="result"
            initial={{ opacity: 0, y: 8 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0 }}
            className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/70 overflow-hidden shadow-xs"
          >
            <div className="px-4 py-2.5 border-b border-slate-200/80 dark:border-slate-800/80 bg-slate-50/70 dark:bg-slate-900 flex items-center justify-between text-xs">
              <span className="font-semibold text-slate-700 dark:text-slate-200">
                Resultados: <span className="text-indigo-600 dark:text-indigo-400">{result.rowCount}</span>{' '}
                {result.rowCount === 1 ? 'fila' : 'filas'}
              </span>
              <span className="inline-flex items-center gap-1 text-[11px] font-mono text-slate-400">
                <Clock className="w-3 h-3" />
                {result.durationMs} ms
              </span>
            </div>

            {result.fields.length === 0 ? (
              <div className="p-6 text-center text-xs text-slate-500 dark:text-slate-400">
                Sentencia ejecutada correctamente (sin columnas de retorno).
              </div>
            ) : (
              <div className="overflow-x-auto max-h-[420px]">
                <table className="w-full text-left border-collapse text-xs">
                  <thead className="sticky top-0 bg-slate-100 dark:bg-slate-800/95 text-slate-700 dark:text-slate-200 font-mono text-[11px] uppercase tracking-wider">
                    <tr>
                      <th className="px-3 py-2.5 border-b border-slate-200 dark:border-slate-700 text-slate-400 w-10">
                        #
                      </th>
                      {result.fields.map((f) => (
                        <th
                          key={f}
                          className="px-3.5 py-2.5 border-b border-slate-200 dark:border-slate-700 whitespace-nowrap"
                        >
                          {f}
                        </th>
                      ))}
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-slate-100 dark:divide-slate-800/80">
                    {result.rows.map((row, rIdx) => (
                      <tr
                        key={rIdx}
                        className="hover:bg-indigo-50/40 dark:hover:bg-indigo-500/5 transition-colors"
                      >
                        <td className="px-3 py-2 font-mono text-[11px] text-slate-400">{rIdx + 1}</td>
                        {result.fields.map((f) => {
                          const val = row[f];
                          const isNull = val === null || val === undefined;
                          return (
                            <td
                              key={f}
                              className={`px-3.5 py-2 whitespace-nowrap max-w-xs truncate ${
                                isNull
                                  ? 'italic text-slate-400 dark:text-slate-500 font-mono text-[11px]'
                                  : 'text-slate-800 dark:text-slate-200'
                              }`}
                              title={formatCell(val)}
                            >
                              {formatCell(val)}
                            </td>
                          );
                        })}
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
