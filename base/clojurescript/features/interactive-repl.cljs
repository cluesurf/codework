;; ClojureScript Node REPL session (`clj -M -m cljs.main -re node`):
;; cljs.user=> (def x 21)
;; cljs.user=> (* x 2)
;; 42
(def x 21)
(assert (= (* x 2) 42))
(js/console.log (* x 2))
