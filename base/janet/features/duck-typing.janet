(defn announce [speaker]
  (:speak speaker))

(def dog @{:speak (fn [_] "woof")})
(def robot @{:speak (fn [_] "beep")})

(print (announce dog))   # woof
(print (announce robot)) # beep
