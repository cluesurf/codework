#lang racket

(struct exn:http exn:fail (code) #:transparent)

(define (handle-http-status code)
  (with-handlers ([(lambda (e) (and (exn:http? e) (= (exn:http-code e) 404)))
                   (lambda (_e) "not found")])
    (raise (exn:http (format "HTTP ~a" code)
                     (current-continuation-marks)
                     code))))

(displayln (handle-http-status 404))
(with-handlers ([exn:http? (lambda (e) (displayln (format "propagated ~a" (exn:http-code e))))])
  (handle-http-status 500))
