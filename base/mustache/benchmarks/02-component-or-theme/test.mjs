import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import Mustache from "mustache";

const codePath = process.argv[2];
const template = readFileSync(codePath, "utf8");
const partials = {
  statusBadge: '<span class="status-badge" data-status="{{status}}">{{status}}</span>',
};

const emptyHtml = Mustache.render(
  template,
  { theme: "dark", hasRuns: false, status: "empty", runs: [] },
  partials
);
assert.ok(emptyHtml.includes('data-theme="dark"'), "missing dark theme");
assert.ok(emptyHtml.includes('data-state="empty"'), "missing empty state");
assert.ok(emptyHtml.includes("No benchmark runs recorded"), "missing empty text");
assert.ok(emptyHtml.includes('data-status="empty"'), "missing empty badge");

const populatedHtml = Mustache.render(
  template,
  {
    theme: "light",
    hasRuns: true,
    runs: [
      { language: "Rust", medianFormatted: "3,369", status: "pass" },
      { language: "Python", medianFormatted: "84,210", status: "fail" },
    ],
  },
  partials
);
assert.ok(populatedHtml.includes('data-state="populated"'), "missing populated state");
assert.ok(populatedHtml.includes('data-status="pass"'), "missing pass badge");
assert.ok(populatedHtml.includes('data-status="fail"'), "missing fail badge");
assert.ok(populatedHtml.includes("3,369 us"), "missing formatted timing");

process.stdout.write("pass\n");
