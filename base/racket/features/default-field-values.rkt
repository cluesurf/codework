#lang racket

(define server-options%
  (class object%
    (init-field [host "localhost"]
                [port 8080]
                [tls #f])
    (super-new)))

(define options (new server-options% [port 9000]))
(displayln (list (get-field host options)
                 (get-field port options)
                 (get-field tls options)))
