(defmacro defrecord-with-getters [record-name fields]
  `(do
     (defrecord ~record-name ~fields)
     ~@(for [field fields]
         (let [getter (symbol (str "get-" (name field)))
               field-key (keyword field)]
           `(defn ~getter [instance#]
              (~field-key instance#))))))

(defrecord-with-getters Point [x y])

(def point (->Point 3 8))
(println [(get-x point) (get-y point)]) ; => [3 8]
