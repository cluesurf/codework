(defn display-name [nickname]
  (if (is nickname None)
    "guest"
    nickname))

(setv nickname None)
(print (display-name nickname)) ; => guest
(print (display-name "Ada"))    ; => Ada
(print (display-name ""))       ; => ""
