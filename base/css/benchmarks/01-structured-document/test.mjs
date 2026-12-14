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

assert.match(source, /\.benchmark-card\s*\{/, "missing benchmark card rule");
assert.match(source, /text-align:\s*right/, "missing right-aligned numeric column");
assert.match(source, /font-variant-numeric:\s*tabular-nums/, "missing tabular-nums declaration");
assert.ok(source.includes("\\003c"), "missing escaped < character");
assert.ok(source.includes("\\003e"), "missing escaped > character");
assert.ok(source.includes("\\0026"), "missing escaped & character");
assert.match(source, /\.benchmark-code,\s*\.benchmark-math/, "missing code and math block rule");

process.stdout.write("pass\n");
