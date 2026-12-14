let manifest = import "code.ncl" in

let assert_eq = fun label actual expected =>
  if actual == expected then
    true
  else
    std.fail_with "assertion failed: %{label}"
in

let dev_service = manifest.dev in
let prod_service = manifest.prod in
let custom_prod_service =
  manifest.render_service "prod" {
    replicas = 5,
    port = 9090,
    memory_limit_mb = 4096,
    healthcheck = {
      path = "/readyz",
    },
  }
in

let checks = [
  assert_eq "dev.name" dev_service.name "web-api",
  assert_eq "dev.environment" dev_service.environment "dev",
  assert_eq "dev.replicas" dev_service.replicas 1,
  assert_eq "dev.port" dev_service.port 8080,
  assert_eq "dev.memory_limit_mb" dev_service.memory_limit_mb 512,
  assert_eq "dev.healthcheck.path" dev_service.healthcheck.path "/healthz",
  assert_eq "dev.healthcheck.interval_seconds" dev_service.healthcheck.interval_seconds 15,
  assert_eq "prod.environment" prod_service.environment "prod",
  assert_eq "prod.replicas" prod_service.replicas 3,
  assert_eq "prod.memory_limit_mb" prod_service.memory_limit_mb 2048,
  assert_eq "prod.healthcheck.interval_seconds" prod_service.healthcheck.interval_seconds 5,
  assert_eq "prod.healthcheck.retries" prod_service.healthcheck.retries 5,
  assert_eq "custom.replicas" custom_prod_service.replicas 5,
  assert_eq "custom.port" custom_prod_service.port 9090,
  assert_eq "custom.memory_limit_mb" custom_prod_service.memory_limit_mb 4096,
  assert_eq "custom.healthcheck.path" custom_prod_service.healthcheck.path "/readyz",
  assert_eq "custom.healthcheck.interval_seconds" custom_prod_service.healthcheck.interval_seconds 5,
]
in

{
  status = if std.array.all (fun x => x) checks then "pass" else "fail",
  dev = dev_service,
  prod = prod_service,
  custom_prod = custom_prod_service,
}
