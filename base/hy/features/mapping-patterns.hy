(defn handle [event]
  (match event
    {"type" "click" "x" x} x
    _ -1))

(print (handle {"type" "click" "x" 42 "y" 9})) ; => 42
(print (handle {"type" "hover" "x" 10}))       ; => -1
