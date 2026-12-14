(* Supplying only the prefix fixes the first argument and returns a specialized function. *)
let format_tag prefix text = prefix ^ text;;
let info_log = format_tag "[info] ";;

let () =
  assert (info_log "ready" = "[info] ready");
  Printf.printf "%s\n" (info_log "ready");;
