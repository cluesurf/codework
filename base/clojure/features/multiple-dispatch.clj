(defrecord Asteroid [mass])
(defrecord Ship [label])

(defmulti collide (fn [a b] [(class a) (class b)]))

(defmethod collide [Ship Asteroid] [_ _] "shield hit")
(defmethod collide [Asteroid Ship] [_ _] "shield hit")
(defmethod collide [Asteroid Asteroid] [_ _] "bounce")
(defmethod collide [Ship Ship] [_ _] "dock")

(println (collide (->Ship "Nova") (->Asteroid 40))) ; => shield hit
(println (collide (->Asteroid 20) (->Asteroid 40))) ; => bounce
