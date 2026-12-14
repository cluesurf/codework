#lang info

;; Build collection and executable launcher with `raco setup` / `raco exe`:
;;   raco setup greet-cli
;;   raco exe -o greet-cli main.rkt

(define collection "greet-cli")
(define deps '("base"))
(define racket-launcher-names '("greet-cli"))
(define racket-launcher-libraries '("main.rkt"))
