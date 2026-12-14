export function StatusBadge({ status }) {
  return (
    <span className="status-badge" data-status={status}>
      {status}
    </span>
  );
}

export function BenchmarkRunPanel({ runs, theme = "light" }) {
  return (
    <section className="run-panel" data-theme={theme} data-state={runs.length === 0 ? "empty" : "populated"}>
      {runs.length === 0 ? (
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
