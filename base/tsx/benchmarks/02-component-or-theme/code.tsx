export type RunStatus = "pass" | "fail" | "empty";
export type ThemeMode = "light" | "dark";

export interface BenchmarkRun {
  language: string;
  medianMicroseconds: number;
  status: Exclude<RunStatus, "empty">;
}

export interface BenchmarkRunPanelProps {
  runs: readonly BenchmarkRun[];
  theme?: ThemeMode;
}

const statusLabels: Record<RunStatus, string> = {
  pass: "pass",
  fail: "fail",
  empty: "empty",
};

export function StatusBadge({ status }: { status: RunStatus }) {
  return (
    <span className="status-badge" data-status={status}>
      {statusLabels[status]}
    </span>
  );
}

export function BenchmarkRunPanel({ runs, theme = "light" }: BenchmarkRunPanelProps) {
  const isEmpty = runs.length === 0;
  return (
    <section className="run-panel" data-theme={theme} data-state={isEmpty ? "empty" : "populated"}>
      {isEmpty ? (
        <div className="empty-state">
          <span>No benchmark runs recorded</span>
          <StatusBadge status="empty" />
        </div>
      ) : (
        <ul className="run-list">
          {runs.map((run) => (
            <li key={run.language} className="run-item">
              <span>{run.language}</span>
              <span className="numeric">{run.medianMicroseconds.toLocaleString("en-US")} us</span>
              <StatusBadge status={run.status} />
            </li>
          ))}
        </ul>
      )}
    </section>
  );
}
