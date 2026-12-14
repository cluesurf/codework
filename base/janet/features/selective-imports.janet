# Bring only `min` and `max` from `./stats` into the current scope.
(import ./stats :only [min max] :prefix "")

(print (min 3 7)) # 3
(print (max 3 7)) # 7
# Referencing `abs` fails at compile time because it was not imported.
