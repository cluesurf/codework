import .code

assert code.executionOrder == ["compile", "test", "package"]
assert code.stages.compile.dependsOn == []
assert code.stages.compile.outputs == ["build/app.bin"]
assert code.stages.test.dependsOn == ["compile"]
assert code.stages.test.inputs == ["build/app.bin", "tests/suite.json"]
assert code.stages.test.outputs == ["build/test-report.json"]
assert code.stages.package.dependsOn == ["compile", "test"]
assert code.stages.package.inputs == ["build/app.bin", "build/test-report.json"]
assert code.stages.package.outputs == ["dist/service-1.0.0.tar.gz"]

status = "pass"
order = code.executionOrder
