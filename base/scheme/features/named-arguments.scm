(import (scheme base)
        (scheme write)
        (srfi 89))

(define* (connect (host: host "localhost")
                  (port: port 80)
                  (tls: tls #f))
  (string-append (if tls "https://" "http://")
                 host
                 ":"
                 (number->string port)))

(display (connect tls: #t port: 443 host: "example.com"))
(newline)
