---- MODULE AssociativeArrays ----
EXTENDS TLC

Scores == ("ada" :> 95) @@ ("lin" :> 88) @@ ("sam" :> 91)
Updated == [Scores EXCEPT !["lin"] = 92]

LinScore == Updated["lin"]
====
