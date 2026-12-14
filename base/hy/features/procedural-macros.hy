(import hy)

(defmacro make-getters [class-name fields]
  (setv getters
    (lfor field fields
          :setv method-name (hy.models.Symbol (+ "get-" (str field)))
          `(defn ~method-name [self]
             (getattr self ~(hy.mangle field)))))
  `(defclass ~class-name []
     (defn __init__ [self ~@fields]
       ~@(lfor field fields
               `(setattr self ~(hy.mangle field) ~field)))
     ~@getters))

(make-getters Point [x y])

(setv point (Point 3 8))
(print (.get-x point) (.get-y point)) ; => 3 8
