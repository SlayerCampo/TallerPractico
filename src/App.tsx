import { useEffect, useMemo, useState } from 'react';
import exercisesData from './data/exercises.generated.json';
import type { Exercise } from './types';
import { useTheme } from './hooks/useTheme';
import { Topbar } from './components/Topbar';
import { Sidebar } from './components/Sidebar';
import { HeroOverview } from './components/HeroOverview';
import { ExerciseView } from './components/ExerciseView';

const exercises = exercisesData as Exercise[];

function getInitialSlug(): string | null {
  if (typeof window === 'undefined') return null;
  const hash = window.location.hash.replace(/^#\/?/, '').trim();
  if (!hash) return null;
  return exercises.some((e) => e.slug === hash) ? hash : null;
}

export default function App() {
  const { theme, toggleTheme } = useTheme();
  const [selectedSlug, setSelectedSlug] = useState<string | null>(getInitialSlug);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

  useEffect(() => {
    const onHashChange = () => setSelectedSlug(getInitialSlug());
    window.addEventListener('hashchange', onHashChange);
    return () => window.removeEventListener('hashchange', onHashChange);
  }, []);

  const handleSelect = (slug: string | null) => {
    setSelectedSlug(slug);
    window.location.hash = slug ? `#/${slug}` : '';
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const activeIndex = useMemo(
    () => (selectedSlug ? exercises.findIndex((e) => e.slug === selectedSlug) : -1),
    [selectedSlug]
  );

  const activeExercise = activeIndex >= 0 ? exercises[activeIndex] : null;

  return (
    <div className="min-h-screen flex flex-col bg-slate-50 dark:bg-slate-950 text-slate-900 dark:text-slate-100">
      <Topbar
        theme={theme}
        onToggleTheme={toggleTheme}
        onOpenMobileMenu={() => setMobileMenuOpen(true)}
        onGoHome={() => handleSelect(null)}
        activeTitle={
          activeExercise
            ? `Ejercicio ${String(activeExercise.id).padStart(2, '0')} · ${activeExercise.title}`
            : undefined
        }
      />

      <div className="flex-1 flex min-w-0">
        <Sidebar
          exercises={exercises}
          selectedSlug={selectedSlug}
          onSelect={handleSelect}
          mobileOpen={mobileMenuOpen}
          onCloseMobile={() => setMobileMenuOpen(false)}
        />

        <main className="flex-1 min-w-0 px-4 sm:px-6 lg:px-8 py-6">
          {activeExercise ? (
            <ExerciseView
              exercise={activeExercise}
              theme={theme}
              onPrev={
                activeIndex > 0
                  ? () => handleSelect(exercises[activeIndex - 1].slug)
                  : null
              }
              onNext={
                activeIndex < exercises.length - 1
                  ? () => handleSelect(exercises[activeIndex + 1].slug)
                  : null
              }
            />
          ) : (
            <HeroOverview
              exercises={exercises}
              onSelectExercise={(slug) => handleSelect(slug)}
            />
          )}
        </main>
      </div>
    </div>
  );
}
