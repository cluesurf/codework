(setdyn :scale 2)

(defn scaled [value]
  (* value (dyn :scale)))

(defn with-scale-ten [value]
  (with-dyns [:scale 10]
    (scaled value)))

(print (scaled 4))         # 8
(print (with-scale-ten 4)) # 40
