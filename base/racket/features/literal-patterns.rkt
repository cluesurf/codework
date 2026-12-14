#lang racket

(define (http-label code)
  (match code
    [200 "ok"]
    [404 "not_found"]
    [500 "server_error"]
    [_ "other"]))

(displayln (http-label 200))
(displayln (http-label 404))
(displayln (http-label 418))
