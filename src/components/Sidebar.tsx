import { useMemo, useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { Search, LayoutGrid, X, Table2, ChevronRight } from 'lucide-react';
import type { Exercise } from '../types';

interface SidebarProps {
  exercises: Exercise[];
  selectedSlug: string | null;
  onSelect: (slug: string | null) => void;
  mobileOpen: boolean;
  onCloseMobile: () => void;
}

export function Sidebar({
  exercises,
  selectedSlug,
  onSelect,
  mobileOpen,
  onCloseMobile,
}: SidebarProps) {
  const [query, setQuery] = useState('');

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return exercises;
    return exercises.filter(
      (ex) =>
        ex.title.toLowerCase().includes(q) ||
        ex.subtitle.toLowerCase().includes(q) ||
        ex.category.toLowerCase().includes(q) ||
        String(ex.id).includes(q) ||
        ex.tables.some((t) => t.toLowerCase().includes(q))
    );
  }, [exercises, query]);

  const handleSelect = (slug: string | null) => {
    onSelect(slug);
    onCloseMobile();
  };

  const content = (
    <div className="flex flex-col h-full bg-white dark:bg-slate-950 border-r border-slate-200/80 dark:border-slate-800/80">
      <div className="p-4 border-b border-slate-200/70 dark:border-slate-800/70 space-y-3">
        <div className="flex items-center justify-between lg:hidden">
          <span className="text-xs font-bold uppercase tracking-wider text-slate-500 dark:text-slate-400">
            Menú de Casos ({exercises.length})
          </span>
          <button
            type="button"
            onClick={onCloseMobile}
            className="p-1.5 rounded-lg hover:bg-slate-100 dark:hover:bg-slate-800 text-slate-500 cursor-pointer"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        <button
          type="button"
          onClick={() => handleSelect(null)}
          className={`w-full flex items-center gap-2.5 px-3 py-2.5 rounded-xl text-sm font-semibold transition-all cursor-pointer ${
            selectedSlug === null
              ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/25'
              : 'text-slate-700 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-900'
          }`}
        >
          <LayoutGrid className="w-4 h-4 shrink-0" />
          <span>Resumen General</span>
          <span
            className={`ml-auto text-[11px] px-2 py-0.5 rounded-full ${
              selectedSlug === null
                ? 'bg-white/20 text-white'
                : 'bg-slate-200/70 dark:bg-slate-800 text-slate-600 dark:text-slate-400'
            }`}
          >
            {exercises.length}
          </span>
        </button>

        <div className="relative">
          <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none" />
          <input
            type="text"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Buscar caso, tema o tabla..."
            className="w-full pl-9 pr-3 py-2 text-xs rounded-xl bg-slate-100/80 dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 text-slate-800 dark:text-slate-200 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-indigo-500/40 focus:border-indigo-500 transition-all"
          />
        </div>
      </div>

      <nav className="flex-1 overflow-y-auto p-3 space-y-1">
        <div className="px-2 pb-1.5 flex items-center justify-between">
          <span className="text-[11px] font-semibold uppercase tracking-wider text-slate-400 dark:text-slate-500">
            Ejercicios del Taller
          </span>
          <span className="text-[11px] text-slate-400">{filtered.length}/{exercises.length}</span>
        </div>

        {filtered.map((ex) => {
          const isActive = selectedSlug === ex.slug;
          return (
            <button
              key={ex.slug}
              type="button"
              onClick={() => handleSelect(ex.slug)}
              className={`relative w-full text-left px-3 py-2.5 rounded-xl transition-all group cursor-pointer flex items-center gap-3 ${
                isActive
                  ? 'text-indigo-700 dark:text-indigo-200'
                  : 'text-slate-600 dark:text-slate-400 hover:bg-slate-100/80 dark:hover:bg-slate-900/70 hover:text-slate-900 dark:hover:text-slate-100'
              }`}
            >
              {isActive && (
                <motion.div
                  layoutId="sidebar-active-pill"
                  transition={{ type: 'spring', stiffness: 380, damping: 30 }}
                  className="absolute inset-0 rounded-xl bg-indigo-50 dark:bg-indigo-500/15 border border-indigo-200/90 dark:border-indigo-500/30"
                />
              )}

              <span
                className={`relative z-10 w-7 h-7 rounded-lg flex items-center justify-center text-xs font-bold shrink-0 transition-colors ${
                  isActive
                    ? 'bg-indigo-600 text-white shadow-sm'
                    : 'bg-slate-100 dark:bg-slate-900 text-slate-500 dark:text-slate-400 group-hover:bg-slate-200/80 dark:group-hover:bg-slate-800'
                }`}
              >
                {String(ex.id).padStart(2, '0')}
              </span>

              <div className="relative z-10 min-w-0 flex-1">
                <p className="text-xs font-semibold truncate">{ex.title}</p>
                <div className="flex items-center gap-2 mt-0.5 text-[11px] text-slate-400 dark:text-slate-500">
                  <span className="inline-flex items-center gap-1">
                    <Table2 className="w-3 h-3" />
                    {ex.tableCount} tablas
                  </span>
                  <span>·</span>
                  <span className="truncate">{ex.category}</span>
                </div>
              </div>

              <ChevronRight
                className={`relative z-10 w-3.5 h-3.5 shrink-0 transition-transform ${
                  isActive
                    ? 'text-indigo-500 translate-x-0.5'
                    : 'text-slate-300 dark:text-slate-700 group-hover:translate-x-0.5'
                }`}
              />
            </button>
          );
        })}

        {filtered.length === 0 && (
          <div className="text-center py-8 px-4 text-xs text-slate-400">
            No se encontraron ejercicios para "{query}".
          </div>
        )}
      </nav>
    </div>
  );

  return (
    <>
      <aside className="hidden lg:block w-80 shrink-0 h-[calc(100vh-4rem)] sticky top-16">
        {content}
      </aside>

      <AnimatePresence>
        {mobileOpen && (
          <div className="fixed inset-0 z-50 lg:hidden flex">
            <motion.div
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              onClick={onCloseMobile}
              className="fixed inset-0 bg-slate-950/50 backdrop-blur-xs"
            />
            <motion.aside
              initial={{ x: '-100%' }}
              animate={{ x: 0 }}
              exit={{ x: '-100%' }}
              transition={{ type: 'spring', stiffness: 320, damping: 32 }}
              className="relative w-80 max-w-[85vw] h-full z-10 shadow-2xl"
            >
              {content}
            </motion.aside>
          </div>
        )}
      </AnimatePresence>
    </>
  );
}
