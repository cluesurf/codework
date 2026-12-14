(set 'is-ready true)
(set 'has-error nil)

(println (and is-ready (not has-error)))
(println (or (not is-ready) has-error))
(println (if 1 "truthy" "falsy"))
