package dag

#Stage: {
	name:      string & !=""
	dependsOn: [...string]
	inputs:    [...string]
	outputs:   [string, ...string]
	command:   string & !=""
}

#BuildPipeline: {
	stages: {
		compile: #Stage & {
			name:      "compile"
			dependsOn: []
			inputs:    ["src/main.c", "src/config.h"]
			outputs:   ["build/app.bin"]
			command:   "cc -O2 -o build/app.bin src/main.c"
		}
		test: #Stage & {
			name:      "test"
			dependsOn: [stages.compile.name]
			inputs:    [stages.compile.outputs[0], "tests/suite.json"]
			outputs:   ["build/test-report.json"]
			command:   "./build/app.bin --self-test tests/suite.json > build/test-report.json"
		}
		package: #Stage & {
			name:      "package"
			dependsOn: [stages.compile.name, stages.test.name]
			inputs:    [stages.compile.outputs[0], stages.test.outputs[0]]
			outputs:   ["dist/service-1.0.0.tar.gz"]
			command:   "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json"
		}
	}
	executionOrder: [stages.compile.name, stages.test.name, stages.package.name]
}
