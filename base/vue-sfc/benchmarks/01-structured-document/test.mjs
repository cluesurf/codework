import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { compileScript, compileStyle, compileTemplate, parse } from "@vue/compiler-sfc";

const codePath = process.argv[2];
const source = readFileSync(codePath, "utf8");
const parsed = parse(source, { filename: codePath });

assert.equal(parsed.errors.length, 0, `SFC parse errors: ${parsed.errors.join("; ")}`);
assert.ok(parsed.descriptor.template, "missing <template> block");
assert.ok(parsed.descriptor.scriptSetup, "missing <script setup> block");

const scopeId = "benchmark-card";
const scriptResult = compileScript(parsed.descriptor, { id: scopeId });
assert.ok(scriptResult.content.includes("defineProps"), "missing compiled script");

const templateResult = compileTemplate({
  id: scopeId,
  filename: codePath,
  source: parsed.descriptor.template.content,
  scoped: true,
  compilerOptions: { bindingMetadata: scriptResult.bindings },
});
assert.equal(templateResult.errors.length, 0, `template errors: ${templateResult.errors.join("; ")}`);
assert.ok(templateResult.code.includes("benchmark-table"), "missing compiled table");

for (const styleBlock of parsed.descriptor.styles) {
  const styleResult = compileStyle({
    id: scopeId,
    filename: codePath,
    source: styleBlock.content,
    scoped: styleBlock.scoped,
  });
  assert.equal(styleResult.errors.length, 0, `style errors: ${styleResult.errors.join("; ")}`);
  assert.ok(styleResult.code.includes("tabular-nums"), "missing tabular-nums style");
}

process.stdout.write("pass\n");
