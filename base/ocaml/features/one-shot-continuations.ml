open Effect
open Effect.Deep

type _ Effect.t += AskName : string Effect.t

let greet_user () = "Hello " ^ perform AskName

let handle_ask_name thunk =
  match_with thunk ()
    {
      retc = Fun.id;
      exnc = raise;
      effc = (fun (type a) (eff : a Effect.t) ->
        match eff with
        | AskName -> Some (fun (k : (a, _) continuation) ->
            let greeting = continue k "Ada" in
            (* A second continue k raises Continuation_already_resumed *)
            greeting)
        | _ -> None);
    }

let () = print_endline (handle_ask_name greet_user)
