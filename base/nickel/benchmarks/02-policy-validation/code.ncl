let is_integer = fun n => std.is_number n && n % 1 == 0 in

let is_valid_port = fun port =>
  is_integer port && port >= 1 && port <= 65535
in

let is_valid_replicas = fun environment replicas =>
  is_integer replicas && replicas >= 1 && (environment != "prod" || replicas >= 2)
in

let is_non_root_user = fun run_as_non_root run_as_user =>
  run_as_non_root == true && is_integer run_as_user && run_as_user > 0
in

let is_non_empty_tag = fun tag =>
  std.is_string tag && std.string.length (std.string.trim tag) > 0
in

let port_contract = std.contract.from_predicate is_valid_port in
let non_root_uid_contract = std.contract.from_predicate (fun uid => is_integer uid && uid > 0) in
let non_empty_tag_contract = std.contract.from_predicate is_non_empty_tag in

let service_contract = {
  environment | [| 'dev, 'prod |],
  port | port_contract,
  replicas | Number,
  run_as_non_root | std.contract.from_predicate (fun flag => flag == true),
  run_as_user | non_root_uid_contract,
  image_tag | non_empty_tag_contract,
}
in

let validate_service_fn = fun svc =>
  let found_violations =
    (if is_valid_port svc.port then [] else ["port_out_of_range"])
    @ (if is_valid_replicas svc.environment svc.replicas then [] else ["prod_replicas_below_minimum"])
    @ (if is_non_root_user svc.run_as_non_root svc.run_as_user then [] else ["root_user_disallowed"])
    @ (if is_non_empty_tag svc.image_tag then [] else ["empty_image_tag"])
  in
  {
    valid = std.array.length found_violations == 0,
    violations = found_violations,
  }
in

{
  Port = port_contract,
  NonRootUid = non_root_uid_contract,
  NonEmptyTag = non_empty_tag_contract,
  ServiceContract = service_contract,
  validate_service = validate_service_fn,
}
