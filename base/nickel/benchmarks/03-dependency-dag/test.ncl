let dag = import "code.ncl" in

let assert_eq = fun label actual expected =>
  if actual == expected then
    true
  else
    std.fail_with "assertion failed: %{label}"
in

let checks = [
  assert_eq "order" dag.execution_order ["compile", "test", "package"],
  assert_eq "compile.depends_on" dag.stages.compile.depends_on [],
  assert_eq "compile.outputs" dag.stages.compile.outputs ["build/app.bin"],
  assert_eq "test.depends_on" dag.stages.test.depends_on ["compile"],
  assert_eq "test.inputs" dag.stages.test.inputs ["build/app.bin", "tests/suite.json"],
  assert_eq "test.outputs" dag.stages.test.outputs ["build/test-report.json"],
  assert_eq "package.depends_on" dag.stages.package.depends_on ["compile", "test"],
  assert_eq "package.inputs" dag.stages.package.inputs ["build/app.bin", "build/test-report.json"],
  assert_eq "package.outputs" dag.stages.package.outputs ["dist/service-1.0.0.tar.gz"],
]
in

{
  status = if std.array.all (fun x => x) checks then "pass" else "fail",
  order = dag.execution_order,
}
