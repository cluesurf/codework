let
  defaults = {
    name = "web-api";
    port = 8080;
    replicas = 1;
    memoryLimitMb = 512;
    healthcheck = {
      path = "/healthz";
      intervalSeconds = 10;
      timeoutSeconds = 2;
      retries = 3;
    };
  };

  environmentPresets = {
    dev = {
      environment = "dev";
      replicas = 1;
      memoryLimitMb = 512;
      healthcheck = {
        intervalSeconds = 15;
      };
    };
    prod = {
      environment = "prod";
      replicas = 3;
      memoryLimitMb = 2048;
      healthcheck = {
        intervalSeconds = 5;
        retries = 5;
      };
    };
  };

  renderService =
    {
      environment ? "dev",
      overrides ? { },
    }:
    let
      preset =
        if builtins.hasAttr environment environmentPresets then
          environmentPresets.${environment}
        else
          throw "unknown environment: ${environment}";
      baseMerged = defaults // preset // overrides;
      mergedHealthcheck =
        defaults.healthcheck
        // (preset.healthcheck or { })
        // (overrides.healthcheck or { });
    in
    baseMerged
    // {
      healthcheck = mergedHealthcheck;
    };
in
{
  inherit defaults environmentPresets renderService;
  dev = renderService { environment = "dev"; };
  prod = renderService { environment = "prod"; };
}
