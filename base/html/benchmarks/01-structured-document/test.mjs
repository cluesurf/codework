import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");

assert.match(source, /^<!DOCTYPE html>/i, "missing HTML5 doctype");
assert.match(source, /<h1>Prime Sieve Summary<\/h1>/, "missing summary heading");
assert.ok(source.includes("2 &lt;= n &lt; 1000000 &amp; status = pass"), "missing escaped constraint text");
assert.ok(source.includes("prime * prime &lt;= limit &amp;&amp; limit &gt; 1"), "missing escaped code block");
assert.match(source, /<table[^>]*class="benchmark-table"/, "missing benchmark table");
assert.match(source, /text-align:\s*right/, "missing right-aligned numeric style");
assert.match(source, /font-variant-numeric:\s*tabular-nums/, "missing tabular numeric alignment");
assert.ok(source.includes("<td class=\"numeric\">3,369</td>"), "missing Rust numeric cell");
assert.ok(source.includes("<td class=\"numeric\">84,210</td>"), "missing Python numeric cell");
assert.match(source, /<math display="block">[\s\S]*<\/math>/, "missing math block");

const voidTags = new Set(["meta", "col", "link", "br", "hr", "img", "input"]);
const withoutStyle = source.replace(/<style>[\s\S]*?<\/style>/g, "");
const tagPattern = /<\/?([a-z][a-z0-9-]*)\b[^>]*>/gi;
const stack = [];
for (const match of withoutStyle.matchAll(tagPattern)) {
  const token = match[0];
  const tagName = match[1].toLowerCase();
  if (voidTags.has(tagName) || token.endsWith("/>")) {
    continue;
  }
  if (token.startsWith("</")) {
    const popped = stack.pop();
    assert.equal(popped, tagName, `mismatched closing tag </${tagName}> for <${popped}>`);
  } else {
    stack.push(tagName);
  }
}
assert.equal(stack.length, 0, `unclosed tags remaining: ${stack.join(", ")}`);

process.stdout.write("pass\n");
