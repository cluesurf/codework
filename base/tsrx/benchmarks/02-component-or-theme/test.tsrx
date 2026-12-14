// Harness fixture for 02-component-or-theme in TSRX.
import { BenchmarkRunPanel } from './code.tsrx';
import type { BenchmarkRun } from './code.tsrx';

const populatedRuns: BenchmarkRun[] = [
  { language: 'Goose', medianMicroseconds: 1180, status: 'pass' },
  { language: 'Tov', medianMicroseconds: 1650, status: 'pass' },
  { language: 'Prism', medianMicroseconds: 2490, status: 'pass' },
];

export function ComponentThemeTest() @{
  <>
    <main class="preview-grid">
      <BenchmarkRunPanel runs={[]} theme="light" />
      <BenchmarkRunPanel runs={populatedRuns} theme="dark" />
    </main>
    <style>
      .preview-grid {
        display: grid;
        gap: 1rem;
      }
    </style>
  </>
}
