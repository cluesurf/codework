load(":code.bzl", "STAGES", "resolve_order")

def assert_eq(label, actual, expected):
    if actual != expected:
        fail(label + ": expected " + repr(expected) + ", got " + repr(actual))

order = resolve_order(STAGES)

assert_eq("order", order, ["compile", "test", "package"])
assert_eq("compile.depends_on", STAGES["compile"]["depends_on"], [])
assert_eq("compile.outputs", STAGES["compile"]["outputs"], ["build/app.bin"])
assert_eq("test.depends_on", STAGES["test"]["depends_on"], ["compile"])
assert_eq("test.inputs", STAGES["test"]["inputs"], ["build/app.bin", "tests/suite.json"])
assert_eq("test.outputs", STAGES["test"]["outputs"], ["build/test-report.json"])
assert_eq("package.depends_on", STAGES["package"]["depends_on"], ["compile", "test"])
assert_eq("package.inputs", STAGES["package"]["inputs"], ["build/app.bin", "build/test-report.json"])
assert_eq("package.outputs", STAGES["package"]["outputs"], ["dist/service-1.0.0.tar.gz"])

print("pass")
