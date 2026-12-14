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

const { BenchmarkRunPanel } = await import(pathToFileURL(bundlePath).href);

const emptyHtml = renderToStaticMarkup(
  createElement(BenchmarkRunPanel, { runs: [], theme: "dark" })
);
assert.ok(emptyHtml.includes("data-theme=\"dark\""), "missing dark theme");
assert.ok(emptyHtml.includes("data-state=\"empty\""), "missing empty state");
assert.ok(emptyHtml.includes("No benchmark runs recorded"), "missing empty text");
assert.ok(emptyHtml.includes("data-status=\"empty\""), "missing empty badge");

const populatedHtml = renderToStaticMarkup(
  createElement(BenchmarkRunPanel, {
    runs: [
      { language: "Rust", medianMicroseconds: 3369, status: "pass" },
      { language: "Python", medianMicroseconds: 84210, status: "fail" },
    ],
    theme: "light",
  })
);
assert.ok(populatedHtml.includes("data-state=\"populated\""), "missing populated state");
assert.ok(populatedHtml.includes("data-status=\"pass\""), "missing pass badge");
assert.ok(populatedHtml.includes("data-status=\"fail\""), "missing fail badge");

process.stdout.write("pass\n");
