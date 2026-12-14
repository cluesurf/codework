def format_tag (prefix: []u8) (text: []u8) : []u8 =
  prefix ++ text

entry main : []u8 =
  let info_log = format_tag "[info] "
  in info_log "ready"
