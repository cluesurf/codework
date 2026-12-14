package dag

pipeline: #BuildPipeline

checks: {
	order:          pipeline.executionOrder & ["compile", "test", "package"]
	compileDeps:    pipeline.stages.compile.dependsOn & []
	compileOut:     pipeline.stages.compile.outputs & ["build/app.bin"]
	testDeps:       pipeline.stages.test.dependsOn & ["compile"]
	testFirstIn:    pipeline.stages.test.inputs[0] & "build/app.bin"
	testOut:        pipeline.stages.test.outputs & ["build/test-report.json"]
	packageDeps:    pipeline.stages.package.dependsOn & ["compile", "test"]
	packageInputs:  pipeline.stages.package.inputs & ["build/app.bin", "build/test-report.json"]
	packageOutputs: pipeline.stages.package.outputs & ["dist/service-1.0.0.tar.gz"]
}

status: "pass"
