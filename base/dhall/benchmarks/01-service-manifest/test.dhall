let manifest = ./code.dhall

let dev = manifest.dev

let prod = manifest.prod

let customProd =
      prod
      // { replicas = 5
         , port = 9090
         , memoryLimitMb = 4096
         , healthcheck = prod.healthcheck // { path = "/readyz" }
         }

let _ = assert : dev.name === "web-api"

let _ = assert : dev.environment === "dev"

let _ = assert : dev.replicas === 1

let _ = assert : dev.port === 8080

let _ = assert : dev.memoryLimitMb === 512

let _ = assert : dev.healthcheck.path === "/healthz"

let _ = assert : dev.healthcheck.intervalSeconds === 15

let _ = assert : prod.environment === "prod"

let _ = assert : prod.replicas === 3

let _ = assert : prod.memoryLimitMb === 2048

let _ = assert : prod.healthcheck.intervalSeconds === 5

let _ = assert : prod.healthcheck.retries === 5

let _ = assert : customProd.replicas === 5

let _ = assert : customProd.port === 9090

let _ = assert : customProd.memoryLimitMb === 4096

let _ = assert : customProd.healthcheck.path === "/readyz"

let _ = assert : customProd.healthcheck.intervalSeconds === 5

in  { status = "pass", dev, prod, customProd }
