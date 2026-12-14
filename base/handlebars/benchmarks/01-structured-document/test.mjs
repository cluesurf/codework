import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import Handlebars from "handlebars";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");
const template = Handlebars.compile(source);

const renderedHtml = template({
  title: "Prime Sieve Summary",
  constraint: "Bounds: 2 <= n < 1000000 & limit > 1",
  rows: [
    { language: "Rust", medianFormatted: "3,369", memoryFormatted: "2,976", status: "pass" },
    { language: "Go", medianFormatted: "7,840", memoryFormatted: "6,144", status: "pass" },
    { language: "Python", medianFormatted: "84,210", memoryFormatted: "14,336", status: "pass" },
  ],
  codeSnippet: "for (let prime = 2; prime * prime <= limit && limit > 1; prime += 1) {}",
  formula: "T(n) = O(n log log n)",
});

assert.ok(renderedHtml.includes("<h1>Prime Sieve Summary</h1>"), "missing heading");
assert.ok(renderedHtml.includes("2 &lt;= n &lt; 1000000 &amp; limit &gt; 1"), "missing escaped constraint");
assert.ok(renderedHtml.includes("prime * prime &lt;= limit &amp;&amp; limit &gt; 1"), "missing escaped code");
assert.ok(renderedHtml.includes("3,369") && renderedHtml.includes("84,210"), "missing numeric cells");
assert.ok(renderedHtml.includes('<math display="block">'), "missing math block");

process.stdout.write("pass\n");
