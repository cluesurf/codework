import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");

let braceDepth = 0;
for (const character of source) {
  if (character === "{") {
    braceDepth += 1;
  } else if (character === "}") {
    braceDepth -= 1;
    assert.ok(braceDepth >= 0, "unexpected closing brace in CSS");
  }
}
assert.equal(braceDepth, 0, "unbalanced braces in CSS");

assert.match(source, /color-scheme:\s*light dark/, "missing color-scheme");
assert.match(source, /@media \(prefers-color-scheme: dark\)/, "missing prefers-color-scheme dark query");
assert.match(source, /\[data-theme="dark"\]/, "missing explicit dark theme selector");
assert.match(source, /@media \(min-width: 48rem\)/, "missing responsive breakpoint");
assert.match(source, /\.run-list:empty::after/, "missing empty state rule");
assert.equal((source.match(/\.run-panel\s*\{/g) ?? []).length, 1, "run-panel rule should not be duplicated");
assert.ok(source.includes("data-status=\"pass\""), "missing pass badge selector");
assert.ok(source.includes("data-status=\"fail\""), "missing fail badge selector");
assert.ok(source.includes("data-status=\"empty\""), "missing empty badge selector");

process.stdout.write("pass\n");
