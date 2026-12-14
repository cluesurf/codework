(fn city-of [user]
  (or (?. user :profile :city) "unknown"))

(print (city-of {:profile {:city "Berkeley"}}))
(print (city-of {}))
