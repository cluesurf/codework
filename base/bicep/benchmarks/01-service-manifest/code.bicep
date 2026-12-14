@allowed([
  'dev'
  'prod'
])
param environment string = 'dev'

param replicasOverride int?
param portOverride int?
param memoryLimitMegabytesOverride int?
param healthcheckPathOverride string?

var defaults = {
  name: 'web-api'
  port: 8080
  replicas: 1
  memoryLimitMegabytes: 512
  healthcheck: {
    path: '/healthz'
    intervalSeconds: 10
    timeoutSeconds: 2
    retries: 3
  }
}

var presets = {
  dev: {
    replicas: 1
    memoryLimitMegabytes: 512
    intervalSeconds: 15
    retries: 3
  }
  prod: {
    replicas: 3
    memoryLimitMegabytes: 2048
    intervalSeconds: 5
    retries: 5
  }
}

var selectedPreset = presets[environment]

var serviceManifest = {
  name: defaults.name
  environment: environment
  port: portOverride ?? defaults.port
  replicas: replicasOverride ?? selectedPreset.replicas
  memoryLimitMegabytes: memoryLimitMegabytesOverride ?? selectedPreset.memoryLimitMegabytes
  healthcheck: {
    path: healthcheckPathOverride ?? defaults.healthcheck.path
    intervalSeconds: selectedPreset.intervalSeconds
    timeoutSeconds: defaults.healthcheck.timeoutSeconds
    retries: selectedPreset.retries
  }
}

output manifest object = serviceManifest
