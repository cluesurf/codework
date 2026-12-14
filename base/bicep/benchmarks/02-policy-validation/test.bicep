test validDevService 'code.bicep' = {
  params: {
    environment: 'dev'
    port: 8080
    replicas: 1
    runAsNonRoot: true
    runAsUser: 1000
    imageTag: 'v1.4.2'
  }
}

test validProdService 'code.bicep' = {
  params: {
    environment: 'prod'
    port: 443
    replicas: 3
    runAsNonRoot: true
    runAsUser: 10001
    imageTag: 'v2.0.0'
  }
}

test invalidProdSingleReplica 'code.bicep' = {
  params: {
    environment: 'prod'
    port: 443
    replicas: 1
    runAsNonRoot: true
    runAsUser: 10001
    imageTag: 'v2.0.0'
  }
}

test invalidRootUser 'code.bicep' = {
  params: {
    environment: 'dev'
    port: 8080
    replicas: 1
    runAsNonRoot: false
    runAsUser: 0
    imageTag: 'v1.0.0'
  }
}

output policyCases array = [
  'validDevService'
  'validProdService'
  'invalidProdSingleReplica'
  'invalidRootUser'
]
