import { useState } from 'react';
import { Copy, Check, Download, FileCode2 } from 'lucide-react';
import { motion } from 'framer-motion';

interface SqlCodeViewerProps {
  estructuraSql: string;
  operacionesSql: string;
  slug: string;
}

export function SqlCodeViewer({ estructuraSql, operacionesSql, slug }: SqlCodeViewerProps) {
  const [activeFile, setActiveFile] = useState<'estructura' | 'operaciones'>('estructura');
  const [copied, setCopied] = useState(false);

  const code = activeFile === 'estructura' ? estructuraSql : operacionesSql;
  const filename = activeFile === 'estructura' ? 'estructura.sql' : 'operaciones.sql';
  const lines = code.split('\n');

  const handleCopy = async () => {
    await navigator.clipboard.writeText(code);
    setCopied(true);
    setTimeout(() => setCopied(false), 1800);
  };

  const handleDownload = () => {
    const blob = new Blob([code], { type: 'text/sql;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `${slug}_${filename}`;
    a.click();
    URL.revokeObjectURL(url);
  };

  return (
    <div className="rounded-2xl border border-slate-200/80 dark:border-slate-800/80 bg-white dark:bg-slate-900/70 overflow-hidden shadow-xs">
      <div className="px-4 py-3 border-b border-slate-200/80 dark:border-slate-800/80 bg-slate-50/80 dark:bg-slate-900 flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-1.5 p-1 rounded-xl bg-slate-200/70 dark:bg-slate-800/90">
          {(['estructura', 'operaciones'] as const).map((tab) => {
            const active = activeFile === tab;
            return (
              <button
                key={tab}
                type="button"
                onClick={() => setActiveFile(tab)}
                className={`relative px-3.5 py-1.5 rounded-lg text-xs font-semibold transition-colors cursor-pointer ${
                  active
                    ? 'text-slate-900 dark:text-white'
                    : 'text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-slate-200'
                }`}
              >
                {active && (
                  <motion.div
                    layoutId="sql-file-tab"
                    transition={{ type: 'spring', stiffness: 400, damping: 32 }}
                    className="absolute inset-0 rounded-lg bg-white dark:bg-slate-950 shadow-xs"
                  />
                )}
                <span className="relative z-10 inline-flex items-center gap-1.5">
                  <FileCode2 className="w-3.5 h-3.5 text-indigo-500" />
                  {tab === 'estructura' ? 'estructura.sql (DDL)' : 'operaciones.sql (DML)'}
                </span>
              </button>
            );
          })}
        </div>

        <div className="flex items-center gap-2">
          <span className="text-[11px] font-mono text-slate-400 hidden sm:inline">
            {lines.length} líneas
          </span>
          <button
            type="button"
            onClick={handleCopy}
            className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-medium border border-slate-200 dark:border-slate-700 hover:bg-slate-100 dark:hover:bg-slate-800 text-slate-700 dark:text-slate-200 transition-colors cursor-pointer"
          >
            {copied ? (
              <>
                <Check className="w-3.5 h-3.5 text-emerald-500" />
                Copiado
              </>
            ) : (
              <>
                <Copy className="w-3.5 h-3.5" />
                Copiar
              </>
            )}
          </button>
          <button
            type="button"
            onClick={handleDownload}
            className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-medium bg-indigo-600 hover:bg-indigo-500 text-white transition-colors cursor-pointer"
          >
            <Download className="w-3.5 h-3.5" />
            Descargar .sql
          </button>
        </div>
      </div>

      <div className="overflow-auto max-h-[600px] bg-slate-950 text-slate-100 p-4 text-xs leading-relaxed font-mono">
        <table className="w-full border-collapse">
          <tbody>
            {lines.map((line, idx) => (
              <tr key={idx} className="hover:bg-slate-900/80">
                <td className="select-none pr-4 text-right text-slate-600 w-10 align-top">
                  {idx + 1}
                </td>
                <td className="whitespace-pre text-slate-200">
                  {line.trimStart().startsWith('--') ? (
                    <span className="text-emerald-400/80">{line}</span>
                  ) : (
                    line
                  )}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
