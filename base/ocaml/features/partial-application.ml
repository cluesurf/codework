let format_tag prefix text = prefix ^ text

let info_log = format_tag "[info] "

let () =
  let message = info_log "ready" in
  assert (message = "[info] ready");
  print_endline message
