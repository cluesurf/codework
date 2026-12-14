format-tag = (prefix, text) -> "#{prefix}#{text}"
info-log = format-tag "[info] ", _

console.log info-log "ready"
