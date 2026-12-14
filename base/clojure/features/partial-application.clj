(defn format-tag [prefix text]
  (str prefix text))

(def info-log (partial format-tag "[info] "))

(println (info-log "ready")) ; => [info] ready
