import { useCallback, useEffect, useRef, useState } from 'react';
import { PGlite } from '@electric-sql/pglite';
import type { Exercise, QueryResult } from '../types';

export function usePGlite(exercise: Exercise | null) {
  const dbRef = useRef<PGlite | null>(null);
  const [status, setStatus] = useState<'idle' | 'loading' | 'ready' | 'error'>('idle');
  const [initError, setInitError] = useState<string | null>(null);
  const [tableCounts, setTableCounts] = useState<Record<string, number>>({});

  const initDb = useCallback(async (ex: Exercise) => {
    setStatus('loading');
    setInitError(null);
    setTableCounts({});

    if (dbRef.current) {
      try {
        await dbRef.current.close();
      } catch {
        // ignore close errors
      }
      dbRef.current = null;
    }

    try {
      const db = new PGlite();
      await db.exec(ex.estructuraSql);
      await db.exec(ex.operacionesSql);
      await db.exec(`SET search_path TO ${ex.schema};`);

      const tablesRes = await db.query<{ table_name: string }>(
        `SELECT table_name FROM information_schema.tables WHERE table_schema = $1 AND table_type = 'BASE TABLE' ORDER BY table_name`,
        [ex.schema]
      );

      const counts: Record<string, number> = {};
      for (const row of tablesRes.rows) {
        const c = await db.query<{ total: number }>(
          `SELECT COUNT(*)::int AS total FROM "${ex.schema}"."${row.table_name}"`
        );
        counts[row.table_name] = c.rows[0]?.total ?? 0;
      }

      dbRef.current = db;
      setTableCounts(counts);
      setStatus('ready');
    } catch (err) {
      setInitError(err instanceof Error ? err.message : String(err));
      setStatus('error');
    }
  }, []);

  useEffect(() => {
    if (!exercise) return;
    let cancelled = false;

    const run = async () => {
      if (!cancelled) {
        await initDb(exercise);
      }
    };
    run();

    return () => {
      cancelled = true;
    };
  }, [exercise, initDb]);

  useEffect(() => {
    return () => {
      if (dbRef.current) {
        dbRef.current.close().catch(() => {});
        dbRef.current = null;
      }
    };
  }, []);

  const runQuery = useCallback(async (sql: string): Promise<QueryResult> => {
    if (!dbRef.current) {
      throw new Error('La instancia de PostgreSQL aún no está lista.');
    }
    const start = performance.now();
    const res = await dbRef.current.query(sql);
    const durationMs = Math.round((performance.now() - start) * 100) / 100;

    return {
      fields: res.fields.map((f) => f.name),
      rows: res.rows as Record<string, unknown>[],
      durationMs,
      rowCount: res.rows.length,
    };
  }, []);

  const resetDb = useCallback(async () => {
    if (exercise) {
      await initDb(exercise);
    }
  }, [exercise, initDb]);

  return { status, initError, tableCounts, runQuery, resetDb };
}
