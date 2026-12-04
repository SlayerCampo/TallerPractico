import { motion } from 'framer-motion';
import {
  Database,
  Layers,
  PlayCircle,
  CheckCircle2,
  ArrowRight,
  Table2,
  FileCode2,
  GitBranch,
} from 'lucide-react';
import type { Exercise } from '../types';

interface HeroOverviewProps {
  exercises: Exercise[];
  onSelectExercise: (slug: string) => void;
}

export function HeroOverview({ exercises, onSelectExercise }: HeroOverviewProps) {
  const totalTables = exercises.reduce((acc, e) => acc + e.tableCount, 0);
  const totalQueries = exercises.reduce((acc, e) => acc + e.queries.length, 0);

  const stats = [
    {
      label: 'Casos de Estudio',
      value: exercises.length,
      sub: 'Modelos completos en 3FN',
      icon: Layers,
      accent: 'from-indigo-500 to-violet-500',
    },
    {
      label: 'Tablas Relacionales',
      value: totalTables,
      sub: 'Con PK, FK, CHECK y UNIQUE',
      icon: Table2,
      accent: 'from-cyan-500 to-blue-500',
    },
    {
      label: 'Consultas en Vivo',
      value: totalQueries,
      sub: 'WHERE, JOIN y GROUP BY',
      icon: PlayCircle,
      accent: 'from-emerald-500 to-teal-500',
    },
    {
      label: 'Motor PostgreSQL',
      value: '100%',
      sub: 'Ejecución real en navegador',
      icon: Database,
      accent: 'from-amber-500 to-orange-500',
    },
  ];

  return (
    <div className="max-w-6xl mx-auto space-y-8 pb-12">
      {/* Hero Banner */}
      <motion.section
        initial={{ opacity: 0, y: 18 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.45 }}
        className="relative overflow-hidden rounded-3xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/70 p-6 sm:p-10 shadow-sm"
      >
        <div className="pointer-events-none absolute -top-24 -right-24 w-72 h-72 rounded-full bg-indigo-500/15 dark:bg-indigo-500/20 blur-3xl" />
        <div className="pointer-events-none absolute -bottom-24 -left-24 w-72 h-72 rounded-full bg-cyan-500/15 dark:bg-cyan-500/15 blur-3xl" />

        <div className="relative z-10 max-w-3xl space-y-4">
          <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full text-xs font-semibold bg-indigo-50 dark:bg-indigo-500/15 text-indigo-700 dark:text-indigo-300 border border-indigo-200/80 dark:border-indigo-500/30">
            <CheckCircle2 className="w-3.5 h-3.5" />
            Curso: Gestión de la Información · Taller Práctico Individual
          </div>

          <h1 className="text-3xl sm:text-4xl lg:text-5xl font-extrabold tracking-tight text-slate-900 dark:text-white leading-tight">
            Diseño e Implementación de{' '}
            <span className="bg-gradient-to-r from-indigo-600 via-violet-600 to-cyan-500 dark:from-indigo-400 dark:via-violet-400 dark:to-cyan-400 bg-clip-text text-transparent">
              Bases de Datos Relacionales
            </span>
          </h1>

          <p className="text-sm sm:text-base text-slate-600 dark:text-slate-300 leading-relaxed">
            Plataforma interactiva de entrega académica con los <strong>17 casos de estudio</strong>{' '}
            normalizados hasta Tercera Forma Normal (3FN), diagramas Entidad-Relación interactivos,
            scripts <code className="px-1.5 py-0.5 rounded bg-slate-100 dark:bg-slate-800 text-xs">estructura.sql</code> y{' '}
            <code className="px-1.5 py-0.5 rounded bg-slate-100 dark:bg-slate-800 text-xs">operaciones.sql</code>, y una
            consola <strong>PostgreSQL en tiempo real</strong> directamente en el navegador.
          </p>

          <div className="pt-2 flex flex-wrap gap-3">
            {exercises[0] && (
              <motion.button
                whileHover={{ scale: 1.02 }}
                whileTap={{ scale: 0.98 }}
                type="button"
                onClick={() => onSelectExercise(exercises[0].slug)}
                className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl text-sm font-semibold bg-indigo-600 hover:bg-indigo-500 text-white shadow-lg shadow-indigo-600/25 transition-colors cursor-pointer"
              >
                Comenzar por el Ejercicio 01
                <ArrowRight className="w-4 h-4" />
              </motion.button>
            )}
            <a
              href="#catalogo-ejercicios"
              className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl text-sm font-semibold border border-slate-200 dark:border-slate-700 bg-white/70 dark:bg-slate-800/70 text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
            >
              Explorar los 17 casos
            </a>
          </div>
        </div>
      </motion.section>

      {/* Stats Grid */}
      <section className="grid grid-cols-2 lg:grid-cols-4 gap-4">
        {stats.map((item, idx) => {
          const Icon = item.icon;
          return (
            <motion.div
              key={item.label}
              initial={{ opacity: 0, y: 14 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.08 * idx, duration: 0.35 }}
              className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/60 p-4 sm:p-5 shadow-xs hover:border-indigo-300 dark:hover:border-indigo-500/40 transition-colors"
            >
              <div className="flex items-center justify-between mb-3">
                <div
                  className={`w-10 h-10 rounded-xl bg-gradient-to-br ${item.accent} flex items-center justify-center text-white shadow-sm`}
                >
                  <Icon className="w-5 h-5" />
                </div>
              </div>
              <div className="text-2xl sm:text-3xl font-extrabold text-slate-900 dark:text-white tracking-tight">
                {item.value}
              </div>
              <div className="text-xs font-semibold text-slate-700 dark:text-slate-200 mt-0.5">
                {item.label}
              </div>
              <div className="text-[11px] text-slate-500 dark:text-slate-400 mt-0.5">{item.sub}</div>
            </motion.div>
          );
        })}
      </section>

      {/* Phases overview */}
      <section className="grid md:grid-cols-3 gap-4">
        {[
          {
            icon: GitBranch,
            phase: 'Fase 1 · Modelado 3FN',
            desc: 'Entidades, atributos, claves PK/FK, cardinalidades y Diagrama ER interactivo con exportación SVG/PNG.',
          },
          {
            icon: FileCode2,
            phase: 'Fase 2 · Implementación DDL',
            desc: 'Scripts estructura.sql en PostgreSQL con restricciones de integridad referencial, CHECK, UNIQUE y ON DELETE.',
          },
          {
            icon: PlayCircle,
            phase: 'Fase 3 · DML y Consultas',
            desc: 'Mínimo 5 registros coherentes por tabla y 5 consultas de negocio ejecutables al instante en PostgreSQL.',
          },
        ].map((p) => {
          const Icon = p.icon;
          return (
            <div
              key={p.phase}
              className="rounded-2xl border border-slate-200/70 dark:border-slate-800/70 bg-slate-100/50 dark:bg-slate-900/40 p-5"
            >
              <div className="flex items-center gap-2.5 text-indigo-600 dark:text-indigo-400 font-semibold text-sm mb-2">
                <Icon className="w-4 h-4" />
                {p.phase}
              </div>
              <p className="text-xs text-slate-600 dark:text-slate-400 leading-relaxed">{p.desc}</p>
            </div>
          );
        })}
      </section>

      {/* Catalog Grid */}
      <section id="catalogo-ejercicios" className="space-y-4">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="text-xl font-bold text-slate-900 dark:text-white">
              Catálogo de Casos de Estudio
            </h2>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              Selecciona cualquier ejercicio para inspeccionar su diagrama ER, código SQL y ejecutar consultas en vivo.
            </p>
          </div>
        </div>

        <div className="grid sm:grid-cols-2 xl:grid-cols-3 gap-4">
          {exercises.map((ex, idx) => (
            <motion.button
              key={ex.slug}
              type="button"
              initial={{ opacity: 0, y: 12 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: Math.min(idx * 0.025, 0.35), duration: 0.3 }}
              whileHover={{ y: -3 }}
              onClick={() => onSelectExercise(ex.slug)}
              className="group text-left rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/60 p-5 hover:border-indigo-400 dark:hover:border-indigo-500/60 hover:shadow-lg hover:shadow-indigo-500/5 transition-all cursor-pointer flex flex-col justify-between gap-4"
            >
              <div className="space-y-2.5">
                <div className="flex items-center justify-between gap-2">
                  <span className="inline-flex items-center justify-center px-2.5 py-1 rounded-lg text-xs font-bold bg-indigo-50 dark:bg-indigo-500/15 text-indigo-700 dark:text-indigo-300">
                    Ejercicio {String(ex.id).padStart(2, '0')}
                  </span>
                  <span className="text-[11px] font-medium px-2 py-0.5 rounded-full bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400">
                    {ex.category}
                  </span>
                </div>

                <div>
                  <h3 className="font-bold text-base text-slate-900 dark:text-white group-hover:text-indigo-600 dark:group-hover:text-indigo-400 transition-colors">
                    {ex.title}
                  </h3>
                  <p className="text-xs text-slate-500 dark:text-slate-400 mt-1 line-clamp-2">
                    {ex.subtitle}
                  </p>
                </div>
              </div>

              <div className="pt-3 border-t border-slate-100 dark:border-slate-800/80 flex items-center justify-between text-xs text-slate-500 dark:text-slate-400">
                <div className="flex items-center gap-3">
                  <span className="inline-flex items-center gap-1">
                    <Table2 className="w-3.5 h-3.5 text-cyan-500" />
                    {ex.tableCount} tablas
                  </span>
                  <span className="inline-flex items-center gap-1">
                    <PlayCircle className="w-3.5 h-3.5 text-emerald-500" />
                    {ex.queries.length} consultas
                  </span>
                </div>
                <ArrowRight className="w-4 h-4 text-slate-400 group-hover:text-indigo-500 group-hover:translate-x-1 transition-all" />
              </div>
            </motion.button>
          ))}
        </div>
      </section>
    </div>
  );
}
