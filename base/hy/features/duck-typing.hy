(defclass Dog []
  (defn speak [self]
    "woof"))

(defclass Robot []
  (defn speak [self]
    "beep"))

(defn announce [speaker]
  (.speak speaker))

(print (announce (Dog)))   ; => woof
(print (announce (Robot))) ; => beep
