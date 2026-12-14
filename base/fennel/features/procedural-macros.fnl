(macro define-record-with-getters [constructor-name fields]
  (local methods {})
  (each [_ field (ipairs fields)]
    (tset methods (.. "get-" field) `(fn [self#] (. self# ,field))))
  `(fn ,constructor-name [...]
     (local arguments# [...])
     (local instance# {})
     (each [index# name# (ipairs ,fields)]
       (tset instance# name# (. arguments# index#)))
     (setmetatable instance# {:__index ,methods})))

(define-record-with-getters make-point ["x" "y"])

(local point (make-point 3 8))
(print (point:get-x))
(print (point:get-y))
