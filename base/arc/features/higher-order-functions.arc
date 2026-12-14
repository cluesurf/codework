(def apply-twice (f value)
  (f (f value)))

(prn (apply-twice [+ _ 3] 4))
