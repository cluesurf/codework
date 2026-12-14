(setv address #[[
Line 1
Line 2]])

(setv lines (.splitlines address))
(print address)
(print (len lines)) ; => 2
