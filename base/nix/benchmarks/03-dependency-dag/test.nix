let
  dag = import ./code.nix;
  stages = dag.stages;
in
assert dag.executionOrder == [
  "compile"
  "test"
  "package"
];
assert stages.compile.dependsOn == [ ];
assert stages.compile.outputs == [ "build/app.bin" ];
assert stages.test.dependsOn == [ "compile" ];
assert builtins.elem "build/app.bin" stages.test.inputs;
assert stages.test.outputs == [ "build/test-report.json" ];
assert stages.package.dependsOn == [
  "compile"
  "test"
];
assert builtins.elem "build/app.bin" stages.package.inputs;
assert builtins.elem "build/test-report.json" stages.package.inputs;
assert stages.package.outputs == [ "dist/service-1.0.0.tar.gz" ];

{
  status = "pass";
  order = dag.executionOrder;
  finalOutput = builtins.head stages.package.outputs;
}
