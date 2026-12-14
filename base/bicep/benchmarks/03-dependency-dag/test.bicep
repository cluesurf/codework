test defaultBuildDag 'code.bicep' = {
  params: {
    version: '1.0.0'
  }
}

test releaseBuildDag 'code.bicep' = {
  params: {
    version: '2.3.0'
  }
}

output verifiedGraphs array = [
  'defaultBuildDag'
  'releaseBuildDag'
]
