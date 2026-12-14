// Authored from upstream TSRX documentation awaiting maintainer execution verification.
// Structured benchmark summary card with tabular numbers, escaped characters, code, and math.

export interface BenchmarkRow {
  language: string;
  medianMicroseconds: number;
  peakMemoryKilobytes: number;
  status: string;
}

export interface BenchmarkSummaryProps {
  title: string;
  constraint: string;
  rows: BenchmarkRow[];
  codeSnippet: string;
  formula: string;
}

export function BenchmarkSummaryCard(props: BenchmarkSummaryProps) @{
  <>
    <article class="benchmark-card">
      <header>
        <h1>{props.title}</h1>
        <p class="constraint">{props.constraint}</p>
      </header>
      <table class="benchmark-table">
        <thead>
          <tr>
            <th>Language</th>
            <th class="numeric">Median (us)</th>
            <th class="numeric">Peak Memory (KB)</th>
            <th>Status</th>
          </tr>
        </thead>
        <tbody>
          @for (const row of props.rows; key row.language) {
            <tr>
              <td>{row.language}</td>
              <td class="numeric">{row.medianMicroseconds.toLocaleString('en-US')}</td>
              <td class="numeric">{row.peakMemoryKilobytes.toLocaleString('en-US')}</td>
              <td>{row.status}</td>
            </tr>
          } @empty {
            <tr>
              <td colspan={4}>No results</td>
            </tr>
          }
        </tbody>
      </table>
      <pre class="benchmark-code"><code>{props.codeSnippet}</code></pre>
      <p class="benchmark-math">
        <math display="block">
          <mtext>{props.formula}</mtext>
        </math>
      </p>
    </article>

    <style>
      .benchmark-card {
        display: grid;
        gap: 1rem;
        padding: 1rem;
      }
      .benchmark-table {
        width: 100%;
        border-collapse: collapse;
      }
      .numeric {
        text-align: right;
        font-variant-numeric: tabular-nums;
      }
    </style>
  </>
}
