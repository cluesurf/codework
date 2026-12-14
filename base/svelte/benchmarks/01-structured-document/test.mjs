import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { compile } from "svelte/compiler";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");

const result = compile(source, {
  filename: codePath,
  generate: "server",
  css: "external",
});

assert.ok(result.js.code.includes("benchmark-card"), "missing compiled component");
assert.ok(result.js.code.includes("benchmark-table"), "missing compiled table");
assert.ok(result.css && result.css.code.includes("tabular-nums"), "missing compiled CSS");

process.stdout.write("pass\n");
