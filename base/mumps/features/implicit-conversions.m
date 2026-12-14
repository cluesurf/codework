; MUMPS operators coerce values implicitly: unary + parses leading numeric text
; ("12m" -> 12), and _ formats numbers as strings before concatenation.
METERS(VALUE)
 QUIT (+VALUE)_"m"

WALKDISTANCE(DISTANCE)
 NEW NUM
 SET NUM=+DISTANCE
 QUIT NUM_"m"

MAIN
 WRITE $$WALKDISTANCE(5),! ; 5m
 WRITE $$WALKDISTANCE($$METERS(12)),! ; 12m
 QUIT
