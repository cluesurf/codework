local defaults = {
  name: 'web-api',
  port: 8080,
  replicas: 1,
  memoryLimitMb: 512,
  healthcheck: {
    path: '/healthz',
    intervalSeconds: 10,
    timeoutSeconds: 2,
    retries: 3,
  },
};

local presets = {
  dev: {
    environment: 'dev',
    replicas: 1,
    memoryLimitMb: 512,
    healthcheck+: {
      intervalSeconds: 15,
    },
  },
  prod: {
    environment: 'prod',
    replicas: 3,
    memoryLimitMb: 2048,
    healthcheck+: {
      intervalSeconds: 5,
      retries: 5,
    },
  },
};

local renderService(environment='dev', overrides={}) =
  assert std.objectHas(presets, environment) : 'unknown environment: ' + environment;
  defaults + presets[environment] + overrides + {
    healthcheck:
      defaults.healthcheck
      + (if std.objectHas(presets[environment], 'healthcheck') then presets[environment].healthcheck else {})
      + (if std.objectHas(overrides, 'healthcheck') then overrides.healthcheck else {}),
  };

{
  defaults: defaults,
  presets: presets,
  renderService: renderService,
  dev: renderService('dev'),
  prod: renderService('prod'),
}
