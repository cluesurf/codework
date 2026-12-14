#lang info

;; Minimal Racket package manifest (`info.rkt`):
;;   raco pkg install
;;   raco setup hello-demo

(define collection "hello-demo")
(define deps '("base"))
(define build-deps '("rackunit-lib"))
(define version "0.1.0")
(define pkg-desc "Minimal hello-demo package")
