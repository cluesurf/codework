let Stage = {
  name | String,
  depends_on | Array String,
  inputs | Array String,
  outputs | Array String,
  command | String,
}
in

let stage_definitions = {
  compile | Stage = {
    name = "compile",
    depends_on = [],
    inputs = ["src/main.c", "src/config.h"],
    outputs = ["build/app.bin"],
    command = "cc -O2 -o build/app.bin src/main.c",
  },
  test | Stage = {
    name = "test",
    depends_on = ["compile"],
    inputs = compile.outputs @ ["tests/suite.json"],
    outputs = ["build/test-report.json"],
    command = "./build/app.bin --self-test tests/suite.json > build/test-report.json",
  },
  package | Stage = {
    name = "package",
    depends_on = ["compile", "test"],
    inputs = compile.outputs @ test.outputs,
    outputs = ["dist/service-1.0.0.tar.gz"],
    command = "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json",
  },
}
in

let contains = fun arr target =>
  std.array.any (fun item => item == target) arr
in

let rec visit = fun visiting order name =>
  if contains visiting name then
    std.fail_with "cycle detected at %{name}"
  else if contains order name then
    order
  else
    let stage = std.record.get name stage_definitions in
    let after_deps =
      std.array.fold_left
        (fun acc dep => visit (visiting @ [name]) acc dep)
        order
        stage.depends_on
    in
    after_deps @ [name]
in

{
  stages = stage_definitions,
  execution_order = visit [] [] "package",
}
