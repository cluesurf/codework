let
  stages = {
    compile = {
      name = "compile";
      dependsOn = [ ];
      inputs = [
        "src/main.c"
        "src/config.h"
      ];
      outputs = [ "build/app.bin" ];
      command = "cc -O2 -o build/app.bin src/main.c";
    };

    test = {
      name = "test";
      dependsOn = [ "compile" ];
      inputs = [
        "build/app.bin"
        "tests/suite.json"
      ];
      outputs = [ "build/test-report.json" ];
      command = "./build/app.bin --self-test tests/suite.json > build/test-report.json";
    };

    package = {
      name = "package";
      dependsOn = [
        "compile"
        "test"
      ];
      inputs = [
        "build/app.bin"
        "build/test-report.json"
      ];
      outputs = [ "dist/service-1.0.0.tar.gz" ];
      command = "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json";
    };
  };

  visit =
    visiting: acc: name:
    if builtins.elem name visiting then
      throw "cycle detected at stage ${name}"
    else if builtins.elem name acc then
      acc
    else
      let
        stage = stages.${name};
        afterDeps = builtins.foldl' (visit (visiting ++ [ name ])) acc stage.dependsOn;
      in
      afterDeps ++ [ name ];

  resolveOrder =
    targetNames:
    builtins.foldl' (visit [ ]) [ ] targetNames;
in
{
  inherit stages resolveOrder;
  executionOrder = resolveOrder [ "package" ];
}
