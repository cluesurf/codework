local stages = {
  compile: {
    name: 'compile',
    dependsOn: [],
    inputs: ['src/main.c', 'src/config.h'],
    outputs: ['build/app.bin'],
    command: 'cc -O2 -o build/app.bin src/main.c',
  },
  test: {
    name: 'test',
    dependsOn: ['compile'],
    inputs: stages.compile.outputs + ['tests/suite.json'],
    outputs: ['build/test-report.json'],
    command: './build/app.bin --self-test tests/suite.json > build/test-report.json',
  },
  package: {
    name: 'package',
    dependsOn: ['compile', 'test'],
    inputs: stages.compile.outputs + stages.test.outputs,
    outputs: ['dist/service-1.0.0.tar.gz'],
    command: 'tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json',
  },
};

local visit(name, visiting, order) =
  assert !std.member(visiting, name) : 'cycle detected at ' + name;
  if std.member(order, name) then
    order
  else
    local afterDeps = std.foldl(
      function(acc, dep) visit(dep, visiting + [name], acc),
      stages[name].dependsOn,
      order,
    );
    afterDeps + [name];

{
  stages: stages,
  resolveOrder(targets):
    std.foldl(function(acc, target) visit(target, [], acc), targets, []),
  executionOrder: self.resolveOrder(['package']),
}
