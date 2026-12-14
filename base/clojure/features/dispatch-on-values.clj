(defmulti area :kind)

(defmethod area :circle [{:keys [radius]}]
  (* 3 radius radius))

(defmethod area :square [{:keys [side]}]
  (* side side))

(println (area {:kind :circle :radius 2})) ; => 12
(println (area {:kind :square :side 5}))   ; => 25
