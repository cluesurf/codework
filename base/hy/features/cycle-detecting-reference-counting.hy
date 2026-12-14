(import gc)

(setv reclaimed 0)

(defclass Node []
  (defn __init__ [self]
    (setv self.next None))

  (defn __del__ [self]
    (global reclaimed)
    (+= reclaimed 1)))

(setv first (Node))
(setv second (Node))
(setv first.next second
      second.next first)

(setv first None
      second None)
(gc.collect)
(print reclaimed) ; => 2
