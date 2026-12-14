// Authored from upstream TSRX documentation awaiting maintainer execution verification.
// Conditional empty vs populated state rendering with light and dark design tokens.

export interface BenchmarkRun {
  language: string;
  medianMicroseconds: number;
  status: 'pass' | 'fail' | 'empty';
}

export interface BenchmarkRunPanelProps {
  runs: BenchmarkRun[];
  theme?: 'light' | 'dark';
}

export function StatusBadge({ status }: { status: BenchmarkRun['status'] }) @{
  <>
    <span class="status-badge" data-status={status}>{status}</span>
    <style>
      .status-badge {
        display: inline-block;
        padding: 0.125rem 0.5rem;
        border-radius: 4px;
        font-weight: 600;
      }
    </style>
  </>
}

export function BenchmarkRunPanel(props: BenchmarkRunPanelProps) @{
  const activeTheme = props.theme ?? 'light';
  const panelState = props.runs.length === 0 ? 'empty' : 'populated';

  <>
    <section class="run-panel" data-theme={activeTheme} data-state={panelState}>
      @if (props.runs.length === 0) {
        <div class="empty-state">
          <span>No benchmark runs recorded</span>
          <StatusBadge status="empty" />
        </div>
      } @else {
        <ul class="run-list">
          @for (const run of props.runs; key run.language) {
            <li class="run-item">
              <span>{run.language}</span>
              <span class="numeric">{run.medianMicroseconds.toLocaleString('en-US') + ' us'}</span>
              <StatusBadge status={run.status} />
            </li>
          }
        </ul>
      }
    </section>

    <style>
      .run-panel {
        --surface-background: #ffffff;
        --surface-subtle: #f4f4f5;
        --ink-primary: #18181b;
        background: var(--surface-background);
        color: var(--ink-primary);
        padding: 1rem;
      }
      .run-panel[data-theme='dark'] {
        --surface-background: #09090b;
        --surface-subtle: #18181b;
        --ink-primary: #fafafa;
      }
      .run-list {
        display: grid;
        gap: 0.5rem;
        list-style: none;
        padding: 0;
        margin: 0;
      }
      .run-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: var(--surface-subtle);
        padding: 0.5rem 0.75rem;
        border-radius: 4px;
      }
      .numeric {
        font-variant-numeric: tabular-nums;
      }
    </style>
  </>
}
