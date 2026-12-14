test devDefaults 'code.bicep' = {
  params: {
    environment: 'dev'
  }
}

test prodPreset 'code.bicep' = {
  params: {
    environment: 'prod'
  }
}

test explicitOverrides 'code.bicep' = {
  params: {
    environment: 'prod'
    replicasOverride: 5
    portOverride: 9090
    memoryLimitMegabytesOverride: 4096
    healthcheckPathOverride: '/readyz'
  }
}

output verifiedCases array = [
  'devDefaults'
  'prodPreset'
  'explicitOverrides'
]
