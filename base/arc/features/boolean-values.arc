(with (is-ready t has-error nil)
  (prn (and is-ready (no has-error)))
  (prn (or (no is-ready) has-error))
  ; In Arc only nil is falsy; non-nil values such as 1 are truthy
  (prn (if 1 "truthy" "falsy")))
