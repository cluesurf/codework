(fn hypotenuse [width height]
  (fn square [value]
    (* value value))
  (math.sqrt (+ (square width) (square height))))

(print (hypotenuse 3.0 4.0))
(print (hypotenuse 5.0 12.0))
