(local vehicle
  {:wheels 4
   :describe (fn [self]
               (.. self.wheels " wheels"))})

(local bike (setmetatable {:wheels 2} {:__index vehicle}))

(print (bike:describe))
(print (vehicle:describe))
