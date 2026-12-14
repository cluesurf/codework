import type { CSSProperties } from "react";

export type RunStatus = "pass" | "fail" | "timeout";

export interface BenchmarkRow {
  language: string;
  medianMicroseconds: number;
  peakMemoryKilobytes: number;
  status: RunStatus;
}

export interface BenchmarkSummaryProps {
  title: string;
  constraint: string;
  rows: readonly BenchmarkRow[];
  codeSnippet: string;
  formula: string;
}

const numericCellStyle: CSSProperties = {
  textAlign: "right",
  fontVariantNumeric: "tabular-nums",
};

export function BenchmarkSummaryCard({
  title,
  constraint,
  rows,
  codeSnippet,
  formula,
}: BenchmarkSummaryProps) {
  return (
    <article className="benchmark-card">
      <header>
        <h1>{title}</h1>
        <p className="constraint">{constraint}</p>
      </header>
      <table className="benchmark-table">
        <thead>
          <tr>
            <th>Language</th>
            <th style={numericCellStyle}>Median (us)</th>
            <th style={numericCellStyle}>Peak Memory (KB)</th>
            <th>Status</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((row) => (
            <tr key={row.language}>
              <td>{row.language}</td>
              <td style={numericCellStyle}>{row.medianMicroseconds.toLocaleString("en-US")}</td>
              <td style={numericCellStyle}>{row.peakMemoryKilobytes.toLocaleString("en-US")}</td>
              <td>{row.status}</td>
            </tr>
          ))}
        </tbody>
      </table>
      <pre className="benchmark-code">
        <code>{codeSnippet}</code>
      </pre>
      <p className="benchmark-math">
        <math display="block">
          <mtext>{formula}</mtext>
        </math>
      </p>
    </article>
  );
}
