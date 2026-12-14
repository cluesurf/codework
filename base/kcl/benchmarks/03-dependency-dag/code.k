schema Stage:
    name: str
    dependsOn: [str] = []
    inputs: [str] = []
    outputs: [str]
    command: str

    check:
        len(name) > 0, "stage name must be non-empty"
        len(outputs) > 0, "stage outputs must be non-empty"

compile = Stage {
    name = "compile"
    dependsOn = []
    inputs = ["src/main.c", "src/config.h"]
    outputs = ["build/app.bin"]
    command = "cc -O2 -o build/app.bin src/main.c"
}

testStage = Stage {
    name = "test"
    dependsOn = [compile.name]
    inputs = compile.outputs + ["tests/suite.json"]
    outputs = ["build/test-report.json"]
    command = "./build/app.bin --self-test tests/suite.json > build/test-report.json"
}

packageStage = Stage {
    name = "package"
    dependsOn = [compile.name, testStage.name]
    inputs = compile.outputs + testStage.outputs
    outputs = ["dist/service-1.0.0.tar.gz"]
    command = "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json"
}

stages = {
    compile = compile
    test = testStage
    package = packageStage
}

executionOrder = [compile.name, testStage.name, packageStage.name]
