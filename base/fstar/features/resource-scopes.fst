module ResourceScopes

open FStar.All
open FStar.ST
open FStar.List.Tot

let with_mock_lock (#a : Type) (log : ref (list string)) (body : unit -> ML a) : ML a =
  log := !log @ ["acquired"];
  let release () : St unit =
    log := !log @ ["released"]
  in
  try
    let result = body () in
    release ();
    result
  with
  | err ->
      release ();
      raise err

let run_normal (log : ref (list string)) : ML unit =
  with_mock_lock log (fun () -> log := !log @ ["work"])
