(local is-ready true)
(local has-error false)

(print (and is-ready (not has-error)))
(print (or (not is-ready) has-error))
(print (or false (> 3 5)))
(print (= (type true) "boolean"))
;; Only `false` and `nil` are falsy in Fennel; integer `1` is truthy.
(print (if 1 "truthy" "falsy"))
