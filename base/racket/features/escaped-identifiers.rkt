#lang racket

(define (read-escaped)
  (let ([|class| "widget"]
        [|type| "component"])
    |class|))

(displayln (read-escaped))
