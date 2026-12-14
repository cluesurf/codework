(defclass Rectangle []
  (defn __init__ [self width height]
    (when (or (<= width 0) (<= height 0))
      (raise (ValueError "width and height must be positive")))
    (setv self.width width
          self.height height
          self.area (* width height))))

(setv box (Rectangle 3 6))
(print box.width box.height box.area) ; => 3 6 18

(try
  (Rectangle -1 4)
  (except [error ValueError]
    (print f"rejected: {error}")))
