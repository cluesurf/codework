run "verify_three_stage_dag" {
  command = plan

  assert {
    condition     = output.dag.order == ["compile", "test", "package"]
    error_message = "expected deterministic compile -> test -> package order"
  }

  assert {
    condition     = length(output.dag.stages.compile.depends_on) == 0
    error_message = "compile stage must have no upstream dependencies"
  }

  assert {
    condition     = contains(output.dag.stages.test.inputs, "build/app.bin")
    error_message = "test stage must consume compile output build/app.bin"
  }

  assert {
    condition     = output.dag.stages.test.depends_on == ["compile"]
    error_message = "test stage must depend on compile"
  }

  assert {
    condition     = contains(output.dag.stages.package.inputs, "build/app.bin") && contains(output.dag.stages.package.inputs, "build/test-report.json")
    error_message = "package stage must consume compile and test outputs"
  }

  assert {
    condition     = output.dag.stages.package.outputs == ["dist/service-1.0.0.tar.gz"]
    error_message = "package stage must emit dist/service-1.0.0.tar.gz"
  }
}
