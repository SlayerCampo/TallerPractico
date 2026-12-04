import { Database, Menu, Moon, Sun, Sparkles, Home } from 'lucide-react';
import { motion } from 'framer-motion';
import type { Theme } from '../hooks/useTheme';

interface TopbarProps {
  theme: Theme;
  onToggleTheme: () => void;
  onOpenMobileMenu: () => void;
  onGoHome: () => void;
  activeTitle?: string;
}

export function Topbar({
  theme,
  onToggleTheme,
  onOpenMobileMenu,
  onGoHome,
  activeTitle,
}: TopbarProps) {
  return (
    <header className="sticky top-0 z-30 h-16 border-b border-slate-200/80 dark:border-slate-800/80 bg-white/80 dark:bg-slate-950/80 backdrop-blur-xl">
      <div className="h-full px-4 lg:px-6 flex items-center justify-between gap-4">
        <div className="flex items-center gap-3 min-w-0">
          <button
            type="button"
            onClick={onOpenMobileMenu}
            className="lg:hidden p-2 rounded-xl text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors cursor-pointer"
            aria-label="Abrir menú de ejercicios"
          >
            <Menu className="w-5 h-5" />
          </button>

          <button
            type="button"
            onClick={onGoHome}
            className="flex items-center gap-2.5 group cursor-pointer text-left min-w-0"
          >
            <div className="w-9 h-9 rounded-xl bg-gradient-to-br from-indigo-600 via-violet-600 to-cyan-500 flex items-center justify-center text-white shadow-md shadow-indigo-500/20 group-hover:scale-105 transition-transform shrink-0">
              <Database className="w-4.5 h-4.5" />
            </div>
            <div className="min-w-0">
              <div className="flex items-center gap-2">
                <span className="font-bold text-sm sm:text-base tracking-tight text-slate-900 dark:text-white truncate">
                  Taller Bases de Datos
                </span>
                <span className="hidden sm:inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-[11px] font-semibold bg-emerald-500/10 text-emerald-700 dark:text-emerald-300 border border-emerald-500/20">
                  <Sparkles className="w-3 h-3" />
                  PostgreSQL Live
                </span>
              </div>
              <p className="text-[11px] text-slate-500 dark:text-slate-400 truncate">
                {activeTitle ? activeTitle : 'Gestión de la Información · 17 Modelos 3FN'}
              </p>
            </div>
          </button>
        </div>

        <div className="flex items-center gap-2 shrink-0">
          {activeTitle && (
            <button
              type="button"
              onClick={onGoHome}
              className="hidden sm:inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-medium text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800/80 border border-slate-200/80 dark:border-slate-800 transition-colors cursor-pointer"
            >
              <Home className="w-3.5 h-3.5" />
              Portada
            </button>
          )}

          <motion.button
            whileTap={{ scale: 0.92 }}
            type="button"
            onClick={onToggleTheme}
            className="relative p-2.5 rounded-xl border border-slate-200/90 dark:border-slate-800 bg-slate-100/70 dark:bg-slate-900 text-slate-700 dark:text-slate-200 hover:border-indigo-400/60 dark:hover:border-indigo-500/50 transition-colors cursor-pointer"
            aria-label={theme === 'dark' ? 'Cambiar a modo claro' : 'Cambiar a modo oscuro'}
            title={theme === 'dark' ? 'Modo claro' : 'Modo oscuro'}
          >
            <motion.div
              key={theme}
              initial={{ rotate: -90, opacity: 0, scale: 0.7 }}
              animate={{ rotate: 0, opacity: 1, scale: 1 }}
              transition={{ duration: 0.25 }}
            >
              {theme === 'dark' ? <Sun className="w-4 h-4 text-amber-400" /> : <Moon className="w-4 h-4 text-indigo-600" />}
            </motion.div>
          </motion.button>
        </div>
      </div>
    </header>
  );
}
