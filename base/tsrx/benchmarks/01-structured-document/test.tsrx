// Harness fixture for 01-structured-document in TSRX.
import { BenchmarkSummaryCard } from './code.tsrx';
import type { BenchmarkRow } from './code.tsrx';

const sampleRows: BenchmarkRow[] = [
  { language: 'Rust', medianMicroseconds: 1420, peakMemoryKilobytes: 3840, status: 'pass' },
  { language: 'Goose', medianMicroseconds: 1180, peakMemoryKilobytes: 2912, status: 'pass' },
  { language: 'Tov', medianMicroseconds: 1650, peakMemoryKilobytes: 4120, status: 'pass' },
];

export function StructuredDocumentTest() @{
  <>
    <BenchmarkSummaryCard
      title="Prime Sieve Summary"
      constraint="Requirement: median < 50000 & peak > 0 (status == pass)"
      rows={sampleRows}
      codeSnippet="prime_sieve(1000000) -> 78498 999983 37550402023"
      formula="pi(10^6) = 78498, sum = 37550402023"
    />
  </>
}
