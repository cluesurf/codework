|| Supplying fewer arguments than a function's arity specializes it
format_tag :: [char] -> [char] -> [char]
format_tag prefix text = prefix ++ text

info_log :: [char] -> [char]
info_log = format_tag "[info] "

message :: [char]
message = info_log "ready"
