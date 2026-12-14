let format_tag = fun prefix text => prefix ++ text in
let info_log = format_tag "[info] " in
{
  message = info_log "ready",
}
