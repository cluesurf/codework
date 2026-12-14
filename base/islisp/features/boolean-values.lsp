(let ((is-ready t)
      (has-error nil))
  (format (standard-output) "ok=~A fail=~A int-truthy=~A~%"
          (and is-ready (not has-error))
          (or (not is-ready) has-error)
          (if 1 t nil)))
