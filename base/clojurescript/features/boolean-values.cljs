(let [is-ready true
      has-error false]
  (assert (true? (and is-ready (not has-error))))
  (assert (false? (or (not is-ready) has-error)))
  ;; In ClojureScript only `false` and `nil` are falsy; 1 is truthy, not boolean.
  (assert (false? (boolean? 1)))
  (assert (true? (boolean 1))))
