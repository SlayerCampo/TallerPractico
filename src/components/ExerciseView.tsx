import { useRef, useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import JSZip from 'jszip';
import {
  BookOpen,
  GitBranch,
  FileCode2,
  Terminal,
  Download,
  ChevronLeft,
  ChevronRight,
  Table2,
  CheckCircle2,
  Database,
  Play,
} from 'lucide-react';
import type { Exercise } from '../types';
import type { Theme } from '../hooks/useTheme';
import { usePGlite } from '../hooks/usePGlite';
import { MermaidDiagram } from './MermaidDiagram';
import { SqlCodeViewer } from './SqlCodeViewer';
import { LiveSqlPlayground } from './LiveSqlPlayground';

interface ExerciseViewProps {
  exercise: Exercise;
  theme: Theme;
  onPrev: (() => void) | null;
  onNext: (() => void) | null;
}

type TabKey = 'overview' | 'diagram' | 'sql' | 'live';

export function ExerciseView({ exercise, theme, onPrev, onNext }: ExerciseViewProps) {
  const [activeTab, setActiveTab] = useState<TabKey>('overview');
  const [liveInitialSql, setLiveInitialSql] = useState<string | undefined>(undefined);
  const latestSvgRef = useRef<string>('');
  const { status, initError, tableCounts, runQuery, resetDb } = usePGlite(exercise);

  const handleDownloadZip = async () => {
    const zip = new JSZip();
    zip.file('estructura.sql', exercise.estructuraSql);
    zip.file('operaciones.sql', exercise.operacionesSql);
    zip.file('README.md', exercise.readmeMd);
    if (latestSvgRef.current) {
      zip.file('diagrama_er.svg', latestSvgRef.current);
    }
    const blob = await zip.generateAsync({ type: 'blob' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `${exercise.slug}.zip`;
    a.click();
    URL.revokeObjectURL(url);
  };

  const openTableInLive = (tableName: string) => {
    setLiveInitialSql(`SELECT * FROM ${tableName} LIMIT 50;`);
    setActiveTab('live');
  };

  const tabs: { key: TabKey; label: string; icon: typeof BookOpen }[] = [
    { key: 'overview', label: 'Resumen y 3FN', icon: BookOpen },
    { key: 'diagram', label: 'Diagrama ER', icon: GitBranch },
    { key: 'sql', label: 'Scripts SQL', icon: FileCode2 },
    { key: 'live', label: 'PostgreSQL en Vivo', icon: Terminal },
  ];

  return (
    <motion.div
      key={exercise.slug}
      initial={{ opacity: 0, y: 12 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ duration: 0.3 }}
      className="max-w-6xl mx-auto space-y-6 pb-12"
    >
      {/* Header Card */}
      <div className="rounded-3xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/70 p-6 shadow-xs">
        <div className="flex flex-col md:flex-row md:items-start justify-between gap-4">
          <div className="space-y-2">
            <div className="flex flex-wrap items-center gap-2">
              <span className="px-2.5 py-1 rounded-lg text-xs font-bold bg-indigo-600 text-white">
                Ejercicio {String(exercise.id).padStart(2, '0')}
              </span>
              <span className="px-2.5 py-1 rounded-lg text-xs font-semibold bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300">
                {exercise.category}
              </span>
              <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg text-xs font-mono bg-emerald-500/10 text-emerald-700 dark:text-emerald-300 border border-emerald-500/20">
                <Database className="w-3 h-3" />
                {exercise.schema}
              </span>
            </div>

            <h1 className="text-2xl sm:text-3xl font-extrabold tracking-tight text-slate-900 dark:text-white">
              {exercise.title}
            </h1>
            <p className="text-sm text-slate-600 dark:text-slate-300 max-w-2xl">
              {exercise.subtitle}
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-2 shrink-0">
            <motion.button
              whileTap={{ scale: 0.96 }}
              type="button"
              onClick={handleDownloadZip}
              className="inline-flex items-center gap-2 px-4 py-2 rounded-xl text-xs font-semibold bg-indigo-600 hover:bg-indigo-500 text-white shadow-sm shadow-indigo-600/20 transition-colors cursor-pointer"
            >
              <Download className="w-3.5 h-3.5" />
              Descargar .ZIP
            </motion.button>

            <div className="inline-flex items-center rounded-xl border border-slate-200 dark:border-slate-800 overflow-hidden">
              <button
                type="button"
                onClick={onPrev ?? undefined}
                disabled={!onPrev}
                className="p-2 hover:bg-slate-100 dark:hover:bg-slate-800 text-slate-600 dark:text-slate-300 disabled:opacity-35 transition-colors cursor-pointer disabled:cursor-not-allowed"
                title="Ejercicio anterior"
              >
                <ChevronLeft className="w-4 h-4" />
              </button>
              <button
                type="button"
                onClick={onNext ?? undefined}
                disabled={!onNext}
                className="p-2 border-l border-slate-200 dark:border-slate-800 hover:bg-slate-100 dark:hover:bg-slate-800 text-slate-600 dark:text-slate-300 disabled:opacity-35 transition-colors cursor-pointer disabled:cursor-not-allowed"
                title="Siguiente ejercicio"
              >
                <ChevronRight className="w-4 h-4" />
              </button>
            </div>
          </div>
        </div>

        {/* Navigation Tabs */}
        <div className="mt-6 pt-4 border-t border-slate-200/70 dark:border-slate-800/70 flex flex-wrap gap-1.5">
          {tabs.map((tab) => {
            const Icon = tab.icon;
            const active = activeTab === tab.key;
            return (
              <button
                key={tab.key}
                type="button"
                onClick={() => {
                  if (tab.key === 'live') setLiveInitialSql(undefined);
                  setActiveTab(tab.key);
                }}
                className={`relative px-4 py-2 rounded-xl text-xs sm:text-sm font-semibold transition-colors cursor-pointer inline-flex items-center gap-2 ${
                  active
                    ? 'text-indigo-700 dark:text-indigo-200'
                    : 'text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-slate-100 hover:bg-slate-100/70 dark:hover:bg-slate-800/60'
                }`}
              >
                {active && (
                  <motion.div
                    layoutId="exercise-active-tab"
                    transition={{ type: 'spring', stiffness: 400, damping: 32 }}
                    className="absolute inset-0 rounded-xl bg-indigo-50 dark:bg-indigo-500/15 border border-indigo-200/90 dark:border-indigo-500/30"
                  />
                )}
                <Icon className="relative z-10 w-4 h-4" />
                <span className="relative z-10">{tab.label}</span>
                {tab.key === 'live' && status === 'ready' && (
                  <span className="relative z-10 w-2 h-2 rounded-full bg-emerald-500" />
                )}
              </button>
            );
          })}
        </div>
      </div>

      {/* Tab Content */}
      <AnimatePresence mode="wait">
        {activeTab === 'overview' && (
          <motion.div
            key="overview"
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -8 }}
            transition={{ duration: 0.22 }}
            className="grid lg:grid-cols-3 gap-6"
          >
            <div className="lg:col-span-2 space-y-6">
              <div className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/60 p-6 space-y-3">
                <h2 className="text-base font-bold text-slate-900 dark:text-white">
                  Descripción del Caso de Estudio
                </h2>
                <p className="text-sm text-slate-600 dark:text-slate-300 leading-relaxed">
                  {exercise.summary}
                </p>
              </div>

              <div className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/60 p-6 space-y-4">
                <h2 className="text-base font-bold text-slate-900 dark:text-white">
                  Normalización Aplicada (1FN → 2FN → 3FN)
                </h2>
                <ul className="space-y-3">
                  {exercise.normalization.map((step, i) => (
                    <li
                      key={i}
                      className="flex items-start gap-3 text-sm text-slate-600 dark:text-slate-300"
                    >
                      <CheckCircle2 className="w-4 h-4 text-emerald-500 shrink-0 mt-0.5" />
                      <span>{step}</span>
                    </li>
                  ))}
                </ul>
              </div>
            </div>

            <div className="space-y-6">
              <div className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/60 p-6 space-y-4">
                <div className="flex items-center justify-between">
                  <h2 className="text-base font-bold text-slate-900 dark:text-white flex items-center gap-2">
                    <Table2 className="w-4 h-4 text-cyan-500" />
                    Tablas ({exercise.tableCount})
                  </h2>
                  <button
                    type="button"
                    onClick={() => setActiveTab('live')}
                    className="text-xs font-semibold text-indigo-600 dark:text-indigo-400 hover:underline cursor-pointer"
                  >
                    Abrir consola →
                  </button>
                </div>

                <div className="space-y-2">
                  {exercise.tables.map((t) => (
                    <button
                      key={t}
                      type="button"
                      onClick={() => openTableInLive(t)}
                      className="w-full flex items-center justify-between px-3 py-2 rounded-xl text-xs font-mono bg-slate-50 dark:bg-slate-950/70 hover:bg-indigo-50 dark:hover:bg-indigo-500/15 border border-slate-200/70 dark:border-slate-800 text-slate-700 dark:text-slate-200 transition-colors cursor-pointer group"
                    >
                      <span className="truncate">{t}</span>
                      <span className="inline-flex items-center gap-1 text-[11px] font-sans text-slate-400 group-hover:text-indigo-600 dark:group-hover:text-indigo-400">
                        {tableCounts[t] !== undefined ? `${tableCounts[t]} filas` : 'Ver'}
                        <Play className="w-3 h-3" />
                      </span>
                    </button>
                  ))}
                </div>
              </div>
            </div>
          </motion.div>
        )}

        {activeTab === 'diagram' && (
          <motion.div
            key="diagram"
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -8 }}
            transition={{ duration: 0.22 }}
          >
            <MermaidDiagram
              chart={exercise.mermaid}
              theme={theme}
              slug={exercise.slug}
              onSvgReady={(svg) => {
                latestSvgRef.current = svg;
              }}
            />
          </motion.div>
        )}

        {activeTab === 'sql' && (
          <motion.div
            key="sql"
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -8 }}
            transition={{ duration: 0.22 }}
          >
            <SqlCodeViewer
              estructuraSql={exercise.estructuraSql}
              operacionesSql={exercise.operacionesSql}
              slug={exercise.slug}
            />
          </motion.div>
        )}

        {activeTab === 'live' && (
          <motion.div
            key="live"
            initial={{ opacity: 0, y: 10 }}
            animate={{ opacity: 1, y: 0 }}
            exit={{ opacity: 0, y: -8 }}
            transition={{ duration: 0.22 }}
          >
            <LiveSqlPlayground
              exercise={exercise}
              status={status}
              initError={initError}
              tableCounts={tableCounts}
              runQuery={runQuery}
              resetDb={resetDb}
              initialSql={liveInitialSql}
            />
          </motion.div>
        )}
      </AnimatePresence>
    </motion.div>
  );
}
