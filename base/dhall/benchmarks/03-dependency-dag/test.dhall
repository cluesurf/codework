let dag = ./code.dhall

let _ = assert : dag.executionOrder === [ "compile", "test", "package" ]

let _ = assert : dag.stages.compile.dependsOn === ([] : List Text)

let _ = assert : dag.stages.compile.outputs === [ "build/app.bin" ]

let _ = assert : dag.stages.test.dependsOn === [ "compile" ]

let _ =
      assert :
        dag.stages.test.inputs === [ "build/app.bin", "tests/suite.json" ]

let _ = assert : dag.stages.test.outputs === [ "build/test-report.json" ]

let _ = assert : dag.stages.package.dependsOn === [ "compile", "test" ]

let _ =
      assert :
        dag.stages.package.inputs
        === [ "build/app.bin", "build/test-report.json" ]

let _ =
      assert : dag.stages.package.outputs === [ "dist/service-1.0.0.tar.gz" ]

in  { status = "pass", order = dag.executionOrder }
