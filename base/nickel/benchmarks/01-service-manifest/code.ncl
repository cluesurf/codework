let Healthcheck = {
  path | String | default = "/healthz",
  interval_seconds | Number | default = 10,
  timeout_seconds | Number | default = 2,
  retries | Number | default = 3,
}
in

let ServiceBase = {
  name | String | default = "web-api",
  environment | String | default = "dev",
  port | Number | default = 8080,
  replicas | Number | default = 1,
  memory_limit_mb | Number | default = 512,
  healthcheck | Healthcheck = {},
}
in

let DevPreset = ServiceBase & {
  environment | priority -10 = "dev",
  replicas | priority -10 = 1,
  memory_limit_mb | priority -10 = 512,
  healthcheck = {
    interval_seconds | priority -10 = 15,
  },
}
in

let ProdPreset = ServiceBase & {
  environment | priority -10 = "prod",
  replicas | priority -10 = 3,
  memory_limit_mb | priority -10 = 2048,
  healthcheck = {
    interval_seconds | priority -10 = 5,
    retries | priority -10 = 5,
  },
}
in

{
  dev = DevPreset,
  prod = ProdPreset,
  render_service = fun environment overrides =>
    let preset =
      if environment == "dev" then
        DevPreset
      else if environment == "prod" then
        ProdPreset
      else
        std.fail_with "unknown environment"
    in
    preset & overrides,
}
