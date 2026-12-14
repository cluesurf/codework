local policy = import 'code.libsonnet';

local validDev = {
  environment: 'dev',
  port: 8080,
  replicas: 1,
  runAsNonRoot: true,
  runAsUser: 10001,
  imageTag: 'v1.4.2',
};

local validProd = validDev + {
  environment: 'prod',
  replicas: 3,
};

local resDev = policy.validateService(validDev);
local resProd = policy.validateService(validProd);
local resPortLow = policy.validateService(validProd + { port: 0 });
local resPortHigh = policy.validateService(validProd + { port: 70000 });
local resProdReplicas = policy.validateService(validProd + { replicas: 1 });
local resRootUid = policy.validateService(validProd + { runAsUser: 0 });
local resRootFlag = policy.validateService(validProd + { runAsNonRoot: false });
local resEmptyTag = policy.validateService(validProd + { imageTag: '' });

assert std.assertEqual(resDev, { valid: true, violations: [] });
assert std.assertEqual(resProd, { valid: true, violations: [] });
assert std.assertEqual(resPortLow, { valid: false, violations: ['port_out_of_range'] });
assert std.assertEqual(resPortHigh, { valid: false, violations: ['port_out_of_range'] });
assert std.assertEqual(resProdReplicas, { valid: false, violations: ['prod_replicas_below_minimum'] });
assert std.assertEqual(resRootUid, { valid: false, violations: ['root_user_disallowed'] });
assert std.assertEqual(resRootFlag, { valid: false, violations: ['root_user_disallowed'] });
assert std.assertEqual(resEmptyTag, { valid: false, violations: ['empty_image_tag'] });

{
  status: 'pass',
  checkedCases: 8,
}
