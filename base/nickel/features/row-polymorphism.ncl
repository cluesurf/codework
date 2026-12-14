let read_name : forall r. { name : String; r } -> String = fun record =>
  record.name
in
let add_badge = fun record =>
  record & { badge = "vip" }
in
let ada = add_badge { name = "Ada", age = 36 } in
let lin = add_badge { name = "Lin" } in
{
  ada = ada,
  lin = lin,
  ada_name = read_name ada,
}
