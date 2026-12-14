# Under `nix eval --pure-eval`, ambient clock, env vars, and network reads are forbidden.
let
  evalConfig =
    {
      host ? "api.local",
      port ? 8080,
      workers ? 4,
    }:
    {
      inherit host port workers;
    };
  serviceConfig = evalConfig { };
in
assert serviceConfig == { host = "api.local"; port = 8080; workers = 4; };
serviceConfig
