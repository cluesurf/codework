local manifest = import 'code.libsonnet';

local dev = manifest.dev;
local prod = manifest.prod;
local customProd = manifest.renderService('prod', {
  replicas: 5,
  port: 9090,
  memoryLimitMb: 4096,
  healthcheck: {
    path: '/readyz',
  },
});

assert std.assertEqual(dev.name, 'web-api');
assert std.assertEqual(dev.environment, 'dev');
assert std.assertEqual(dev.replicas, 1);
assert std.assertEqual(dev.port, 8080);
assert std.assertEqual(dev.memoryLimitMb, 512);
assert std.assertEqual(dev.healthcheck.path, '/healthz');
assert std.assertEqual(dev.healthcheck.intervalSeconds, 15);
assert std.assertEqual(dev.healthcheck.timeoutSeconds, 2);

assert std.assertEqual(prod.environment, 'prod');
assert std.assertEqual(prod.replicas, 3);
assert std.assertEqual(prod.memoryLimitMb, 2048);
assert std.assertEqual(prod.healthcheck.intervalSeconds, 5);
assert std.assertEqual(prod.healthcheck.retries, 5);

assert std.assertEqual(customProd.replicas, 5);
assert std.assertEqual(customProd.port, 9090);
assert std.assertEqual(customProd.memoryLimitMb, 4096);
assert std.assertEqual(customProd.healthcheck.path, '/readyz');
assert std.assertEqual(customProd.healthcheck.intervalSeconds, 5);

{
  status: 'pass',
  dev: dev,
  prod: prod,
  customProd: customProd,
}
