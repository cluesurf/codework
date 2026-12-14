import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import Handlebars from "handlebars";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");
const template = Handlebars.compile(source);

const emptyHtml = template({ theme: "dark", runs: [] });
assert.ok(emptyHtml.includes('data-theme="dark"'), "missing dark theme");
assert.ok(emptyHtml.includes('data-state="empty"'), "missing empty state");
assert.ok(emptyHtml.includes("No benchmark runs recorded"), "missing empty text");
assert.ok(emptyHtml.includes('data-status="empty"'), "missing empty badge");

const populatedHtml = template({
  theme: "light",
  runs: [
    { language: "Rust", medianFormatted: "3,369", status: "pass" },
    { language: "Python", medianFormatted: "84,210", status: "fail" },
  ],
});
assert.ok(populatedHtml.includes('data-state="populated"'), "missing populated state");
assert.ok(populatedHtml.includes('data-status="pass"'), "missing pass badge");
assert.ok(populatedHtml.includes('data-status="fail"'), "missing fail badge");
assert.ok(populatedHtml.includes("3,369 us"), "missing formatted timing");

process.stdout.write("pass\n");
