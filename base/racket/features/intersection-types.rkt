#lang typed/racket

(define-type Named (Object (field [name String])))
(define-type Aged (Object (field [age Integer])))

(: badge (-> (Intersection Named Aged) String))
(define (badge person)
  (format "~a (~a)" (get-field name person) (get-field age person)))

(define person%
  (class object%
    (init-field [name : String] [age : Integer])
    (super-new)))

(displayln (badge (new person% [name "Ada"] [age 36])))
