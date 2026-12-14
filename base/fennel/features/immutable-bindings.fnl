(local port 8080)
(local next-port (+ port 1))
;; Attempting `(set port 9090)` is rejected at compile time because `port` is a `local`.

(print port next-port)
