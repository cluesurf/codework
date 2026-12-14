let policy = import "code.ncl" in

let assert_eq = fun label actual expected =>
  if actual == expected then
    true
  else
    std.fail_with "assertion failed: %{label}"
in

let valid_contract_prod | policy.ServiceContract = {
  environment = 'prod,
  port = 8443,
  replicas = 3,
  run_as_non_root = true,
  run_as_user = 10001,
  image_tag = "v1.4.2",
}
in

let valid_dev = {
  environment = "dev",
  port = 8080,
  replicas = 1,
  run_as_non_root = true,
  run_as_user = 10001,
  image_tag = "v1.4.2",
}
in

let valid_prod = {
  environment = "prod",
  port = 8443,
  replicas = 3,
  run_as_non_root = true,
  run_as_user = 10001,
  image_tag = "v1.4.2",
}
in

let checks = [
  assert_eq "contract_prod" valid_contract_prod.port 8443,
  assert_eq "valid_dev" (policy.validate_service valid_dev) { valid = true, violations = [] },
  assert_eq "valid_prod" (policy.validate_service valid_prod) { valid = true, violations = [] },
  assert_eq "port_zero" (policy.validate_service (valid_prod & { port | force = 0 })) { valid = false, violations = ["port_out_of_range"] },
  assert_eq "port_high" (policy.validate_service (valid_prod & { port | force = 70000 })) { valid = false, violations = ["port_out_of_range"] },
  assert_eq "prod_replicas" (policy.validate_service (valid_prod & { replicas | force = 1 })) { valid = false, violations = ["prod_replicas_below_minimum"] },
  assert_eq "root_uid" (policy.validate_service (valid_prod & { run_as_user | force = 0 })) { valid = false, violations = ["root_user_disallowed"] },
  assert_eq "root_flag" (policy.validate_service (valid_prod & { run_as_non_root | force = false })) { valid = false, violations = ["root_user_disallowed"] },
  assert_eq "empty_tag" (policy.validate_service (valid_prod & { image_tag | force = "" })) { valid = false, violations = ["empty_image_tag"] },
]
in

{
  status = if std.array.all (fun x => x) checks then "pass" else "fail",
  checked_cases = std.array.length checks,
}
