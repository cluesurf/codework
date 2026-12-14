class named label =
  object
    method name : string = label
  end

class virtual loggable =
  object (self : < name : string ; .. >)
    method virtual name : string
    method format_log = Printf.sprintf "[%s] ready" self#name
  end

(* Mixing [loggable] without supplying [name] fails compilation unless virtual. *)
class service label =
  object
    inherit named label
    inherit loggable
  end

let () =
  let api = new service "api" in
  assert (api#format_log = "[api] ready");
  print_endline api#format_log
