import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { compile } from "@mdx-js/mdx";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");

const compiled = String(await compile(source, { outputFormat: "program" }));
assert.ok(compiled.includes("function StatusBadge"), "missing reusable StatusBadge component");
assert.ok(compiled.includes("function BenchmarkRunList"), "missing BenchmarkRunList component");
assert.ok(compiled.includes("runs.length === 0"), "missing empty state branch");
assert.ok(compiled.includes("No benchmark runs recorded"), "missing empty state message");
assert.ok(compiled.includes("populatedRuns"), "missing populated invocation");

process.stdout.write("pass\n");
