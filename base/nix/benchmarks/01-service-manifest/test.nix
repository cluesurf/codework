let
  manifest = import ./code.nix;

  dev = manifest.dev;
  prod = manifest.prod;
  customProd = manifest.renderService {
    environment = "prod";
    overrides = {
      replicas = 5;
      port = 9090;
      memoryLimitMb = 4096;
      healthcheck = {
        path = "/readyz";
      };
    };
  };
in
assert dev.name == "web-api";
assert dev.environment == "dev";
assert dev.replicas == 1;
assert dev.port == 8080;
assert dev.memoryLimitMb == 512;
assert dev.healthcheck.path == "/healthz";
assert dev.healthcheck.intervalSeconds == 15;
assert dev.healthcheck.timeoutSeconds == 2;
assert dev.healthcheck.retries == 3;

assert prod.environment == "prod";
assert prod.replicas == 3;
assert prod.port == 8080;
assert prod.memoryLimitMb == 2048;
assert prod.healthcheck.path == "/healthz";
assert prod.healthcheck.intervalSeconds == 5;
assert prod.healthcheck.retries == 5;

assert customProd.replicas == 5;
assert customProd.port == 9090;
assert customProd.memoryLimitMb == 4096;
assert customProd.healthcheck.path == "/readyz";
assert customProd.healthcheck.intervalSeconds == 5;

{
  status = "pass";
  inherit dev prod customProd;
}
