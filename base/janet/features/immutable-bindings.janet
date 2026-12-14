(def port 8080)
(def next-port (+ port 1))

(print next-port) # 8081

# Attempting to mutate a `def` binding with `set` fails at compile time.
(def rejection
  (try
    (eval-string "(do (def port 8080) (set port 9090))")
    ([error-message] error-message)))

(print rejection)
