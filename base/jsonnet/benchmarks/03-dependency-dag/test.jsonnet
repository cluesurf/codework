local dag = import 'code.libsonnet';

assert std.assertEqual(dag.executionOrder, ['compile', 'test', 'package']);
assert std.assertEqual(dag.stages.compile.dependsOn, []);
assert std.assertEqual(dag.stages.compile.outputs, ['build/app.bin']);
assert std.assertEqual(dag.stages.test.dependsOn, ['compile']);
assert std.member(dag.stages.test.inputs, 'build/app.bin');
assert std.assertEqual(dag.stages.test.outputs, ['build/test-report.json']);
assert std.assertEqual(dag.stages.package.dependsOn, ['compile', 'test']);
assert std.member(dag.stages.package.inputs, 'build/app.bin');
assert std.member(dag.stages.package.inputs, 'build/test-report.json');
assert std.assertEqual(dag.stages.package.outputs, ['dist/service-1.0.0.tar.gz']);

{
  status: 'pass',
  order: dag.executionOrder,
  finalOutput: dag.stages.package.outputs[0],
}
