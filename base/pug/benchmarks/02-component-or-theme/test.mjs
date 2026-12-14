import assert from "node:assert/strict";
import pug from "pug";

const codePath = process.argv[2];
const render = pug.compileFile(codePath);

const emptyHtml = render({ theme: "dark", runs: [] });
assert.ok(emptyHtml.includes('data-theme="dark"'), "missing dark theme");
assert.ok(emptyHtml.includes('data-state="empty"'), "missing empty state");
assert.ok(emptyHtml.includes("No benchmark runs recorded"), "missing empty text");
assert.ok(emptyHtml.includes('data-status="empty"'), "missing empty badge");

const populatedHtml = render({
  theme: "light",
  runs: [
    { language: "Rust", medianMicroseconds: 3369, status: "pass" },
    { language: "Python", medianMicroseconds: 84210, status: "fail" },
  ],
});
assert.ok(populatedHtml.includes('data-state="populated"'), "missing populated state");
assert.ok(populatedHtml.includes('data-status="pass"'), "missing pass badge");
assert.ok(populatedHtml.includes('data-status="fail"'), "missing fail badge");
assert.ok(populatedHtml.includes("3,369 us"), "missing formatted timing");

process.stdout.write("pass\n");
