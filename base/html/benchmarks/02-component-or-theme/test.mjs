import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");

assert.match(source, /color-scheme:\s*light dark/, "missing color-scheme declaration");
assert.match(source, /@media \(prefers-color-scheme: dark\)/, "missing dark media query");
assert.match(source, /\[data-theme="dark"\]/, "missing explicit dark theme override");
assert.match(source, /@media \(min-width: 48rem\)/, "missing responsive breakpoint");
assert.ok(source.includes("data-state=\"populated\""), "missing populated state section");
assert.ok(source.includes("data-state=\"empty\""), "missing empty state section");
assert.ok(source.includes("data-status=\"pass\""), "missing pass status badge");
assert.ok(source.includes("data-status=\"fail\""), "missing fail status badge");
assert.ok(source.includes("data-status=\"empty\""), "missing empty status badge");
assert.ok(source.includes("<template id=\"run-item-template\">"), "missing reusable template element");

process.stdout.write("pass\n");
