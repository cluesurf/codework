(setv log [])

(defclass TrackedBuffer []
  (defn __init__ [self label]
    (setv self.label label))

  (defn __del__ [self]
    (.append log f"deinit:{self.label}")))

(setv first (TrackedBuffer "alpha"))
(setv second first)

(setv first None)
(assert (= log []))
(print "after clearing first:" log)

(setv second None)
(assert (= log ["deinit:alpha"]))
(print "after clearing second:" log)
