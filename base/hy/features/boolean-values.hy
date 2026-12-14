(setv is-ready True)
(setv has-error False)

(print (and is-ready (not has-error))) ; => True
(print (or (not is-ready) has-error))  ; => False
(print (is (type True) bool) (is (type 1) bool)) ; => True False
