(def vehicle
  @{:wheels 4
    :describe (fn [self]
                (string/format "%d wheels" (self :wheels)))})

(def bike (table/setproto @{:wheels 2} vehicle))

(print (:describe bike))    # 2 wheels
(print (:describe vehicle)) # 4 wheels
