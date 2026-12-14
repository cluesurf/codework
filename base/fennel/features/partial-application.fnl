(fn format-tag [prefix text]
  (.. prefix text))

(local info-log (partial format-tag "[info] "))

(print (info-log "ready"))
