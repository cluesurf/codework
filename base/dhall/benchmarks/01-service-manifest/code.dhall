let Environment = < Dev | Prod >

let Healthcheck =
      { path : Text
      , intervalSeconds : Natural
      , timeoutSeconds : Natural
      , retries : Natural
      }

let ServiceManifest =
      { name : Text
      , environment : Text
      , port : Natural
      , replicas : Natural
      , memoryLimitMb : Natural
      , healthcheck : Healthcheck
      }

let defaultHealthcheck
    : Healthcheck
    = { path = "/healthz"
      , intervalSeconds = 10
      , timeoutSeconds = 2
      , retries = 3
      }

let defaults
    : ServiceManifest
    = { name = "web-api"
      , environment = "dev"
      , port = 8080
      , replicas = 1
      , memoryLimitMb = 512
      , healthcheck = defaultHealthcheck
      }

let renderService
    : Environment -> ServiceManifest
    = \(env : Environment) ->
        merge
          { Dev =
              defaults
              // { environment = "dev"
                 , replicas = 1
                 , memoryLimitMb = 512
                 , healthcheck = defaultHealthcheck // { intervalSeconds = 15 }
                 }
          , Prod =
              defaults
              // { environment = "prod"
                 , replicas = 3
                 , memoryLimitMb = 2048
                 , healthcheck =
                     defaultHealthcheck // { intervalSeconds = 5, retries = 5 }
                 }
          }
          env

in  { Environment
    , Healthcheck
    , ServiceManifest
    , defaultHealthcheck
    , defaults
    , renderService
    , dev = renderService Environment.Dev
    , prod = renderService Environment.Prod
    }
