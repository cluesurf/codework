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

let Port = std.contract.from_predicate is_valid_port in
let NonRootUid = std.contract.from_predicate (fun uid => is_integer uid && uid > 0) in
let NonEmptyTag = std.contract.from_predicate is_non_empty_tag in

let ServiceContract = {
  environment | [| 'dev, 'prod |],
  port | Port,
  replicas | Number,
  run_as_non_root | std.contract.from_predicate (fun flag => flag == true),
  run_as_user | NonRootUid,
  image_tag | NonEmptyTag,
}
in

let validate_service = fun svc =>
  let violations =
    (if is_valid_port svc.port then [] else ["port_out_of_range"])
    @ (if is_valid_replicas svc.environment svc.replicas then [] else ["prod_replicas_below_minimum"])
    @ (if is_non_root_user svc.run_as_non_root svc.run_as_user then [] else ["root_user_disallowed"])
    @ (if is_non_empty_tag svc.image_tag then [] else ["empty_image_tag"])
  in
  {
    valid = std.array.length violations == 0,
    violations = violations,
  }
in

{
  Port = Port,
  NonRootUid = NonRootUid,
  NonEmptyTag = NonEmptyTag,
  ServiceContract = ServiceContract,
  validate_service = validate_service,
}
