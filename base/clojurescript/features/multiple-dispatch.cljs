(defmulti collide
  (fn [a b] [(:type a) (:type b)]))

(defmethod collide [:asteroid :ship] [_ _] "hull damaged")
(defmethod collide [:ship :asteroid] [_ _] "shields hit")
(defmethod collide [:asteroid :asteroid] [_ _] "rock fragments")
(defmethod collide [:ship :ship] [_ _] "docking alert")

(assert (= (collide {:type :asteroid} {:type :ship}) "hull damaged"))
(assert (= (collide {:type :ship} {:type :ship}) "docking alert"))
