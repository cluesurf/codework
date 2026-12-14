(macros {:add-compile-offset
         (let [offset 10]
           (fn [value]
             `(+ ,value ,offset)))})

(local offset 1)

(print (add-compile-offset 5))
(print offset)
