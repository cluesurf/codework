(import collections [namedtuple])

(setv Point (namedtuple "Point" ["x" "y"]))
(setv [x y] (Point 3 4)
      [name score] #("Ada" 42))

(print x y)        ; => 3 4
(print name score) ; => Ada 42
