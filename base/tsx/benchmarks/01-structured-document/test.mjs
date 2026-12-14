import assert from "node:assert/strict";
import { mkdirSync } from "node:fs";
import { join } from "node:path";
import { pathToFileURL } from "node:url";
import { build } from "esbuild";
import { createElement } from "react";
import { renderToStaticMarkup } from "react-dom/server";

const codePath = process.argv[2];
const buildDirectory = process.argv[3] ?? ".";
mkdirSync(buildDirectory, { recursive: true });
const bundlePath = join(buildDirectory, "component.mjs");

await build({
  entryPoints: [codePath],
  outfile: bundlePath,
  format: "esm",
  jsx: "automatic",
  loader: { ".tsx": "tsx" },
});

const { BenchmarkSummaryCard } = await import(pathToFileURL(bundlePath).href);
const renderedHtml = renderToStaticMarkup(
  createElement(BenchmarkSummaryCard, {
    title: "Prime Sieve Summary",
    constraint: "Bounds: 2 <= n < 1000000 & limit > 1",
    rows: [
      { language: "Rust", medianMicroseconds: 3369, peakMemoryKilobytes: 2976, status: "pass" },
      { language: "Go", medianMicroseconds: 7840, peakMemoryKilobytes: 6144, status: "pass" },
      { language: "Python", medianMicroseconds: 84210, peakMemoryKilobytes: 14336, status: "pass" },
    ],
    codeSnippet: "for (let prime = 2; prime * prime <= limit && limit > 1; prime += 1) {}",
    formula: "T(n) = O(n log log n)",
  })
);

assert.ok(renderedHtml.includes("<h1>Prime Sieve Summary</h1>"), "missing heading");
assert.ok(renderedHtml.includes("2 &lt;= n &lt; 1000000 &amp; limit &gt; 1"), "missing escaped constraint");
assert.ok(renderedHtml.includes("prime * prime &lt;= limit &amp;&amp; limit &gt; 1"), "missing escaped code");
assert.ok(renderedHtml.includes("text-align:right"), "missing right alignment");
assert.ok(renderedHtml.includes("tabular-nums"), "missing tabular-nums");
assert.ok(renderedHtml.includes("3,369") && renderedHtml.includes("84,210"), "missing numeric cells");

process.stdout.write("pass\n");
