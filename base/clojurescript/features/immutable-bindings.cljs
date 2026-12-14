(let [port 8080
      next-port (inc port)]
  ;; Local bindings in `let` cannot be reassigned; derived values bind anew.
  (assert (= port 8080))
  (assert (= next-port 8081)))
