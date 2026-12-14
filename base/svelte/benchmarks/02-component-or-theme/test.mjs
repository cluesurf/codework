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

assert.ok(result.js.code.includes("No benchmark runs recorded"), "missing empty state branch");
assert.ok(result.js.code.includes("status-badge"), "missing status badge snippet");
assert.ok(result.css && result.css.code.includes("--surface-background"), "missing theme tokens");

process.stdout.write("pass\n");
