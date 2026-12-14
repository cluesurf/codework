import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { transform } from "@astrojs/compiler";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");

const result = await transform(source, { filename: codePath });
const errors = (result.diagnostics ?? []).filter((item) => item.severity === 1);
assert.equal(errors.length, 0, `Astro compiler errors: ${JSON.stringify(errors)}`);
assert.ok(result.code.includes("No benchmark runs recorded"), "missing empty state");
assert.ok(result.code.includes("status-badge"), "missing status badge");
assert.ok(result.css.some((sheet) => sheet.includes("--surface-background")), "missing theme CSS tokens");

process.stdout.write("pass\n");
