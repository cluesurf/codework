(defmodule boolean-values
  (export (demo 0)))

(defun demo ()
  (let* ((is-ready 'true)
         (has-error 'false)
         (can-proceed (andalso is-ready (not has-error)))
         (should-halt (orelse (not is-ready) has-error))
         (int-rejected (try
                         (andalso 1 'true)
                         (catch
                           ((tuple 'error (tuple 'badarg _) _) 'true)
                           ((tuple 'error 'badarg _) 'true)))))
    (tuple can-proceed
           should-halt
           (is_boolean 'true)
           (is_boolean 1)
           int-rejected)))
