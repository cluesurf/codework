@allowed([
  'dev'
  'prod'
])
param environment string

@minValue(1)
@maxValue(65535)
param port int

@minValue(1)
param replicas int

param runAsNonRoot bool
param runAsUser int

@minLength(1)
param imageTag string

var trimmedTag = trim(imageTag)
var validPort = port >= 1 && port <= 65535
var validReplicas = replicas >= 1 && (environment != 'prod' || replicas >= 2)
var validUser = runAsNonRoot && runAsUser > 0
var validImageTag = length(trimmedTag) > 0

assert portInRange = validPort
assert prodReplicaMinimum = validReplicas
assert nonRootContainer = validUser
assert nonEmptyImageTag = validImageTag

output validatedService object = {
  environment: environment
  port: port
  replicas: replicas
  runAsNonRoot: runAsNonRoot
  runAsUser: runAsUser
  imageTag: trimmedTag
  compliant: validPort && validReplicas && validUser && validImageTag
}
