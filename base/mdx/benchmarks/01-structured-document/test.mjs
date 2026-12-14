import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { compile } from "@mdx-js/mdx";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");

const compiled = String(await compile(source, { outputFormat: "program" }));
assert.ok(compiled.includes("Prime Sieve Summary"), "missing compiled heading");
assert.ok(compiled.includes("2 <= n < 1000000 & status = pass"), "missing constraint expression");
assert.ok(compiled.includes("tabular-nums"), "missing tabular numeric alignment");
assert.ok(compiled.includes("language-js"), "missing fenced code block");
assert.ok(compiled.includes("language-math"), "missing math block");

process.stdout.write("pass\n");
