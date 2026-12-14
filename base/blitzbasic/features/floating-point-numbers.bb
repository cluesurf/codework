Function CircleArea#(radius#)
    Return 3.141592653589793 * radius# * radius#
End Function

Local area# = CircleArea#(2.5)
Local posInf# = 1.0 / 0.0
Local notANum# = 0.0 / 0.0
Print area#                ; 19.634954
Print posInf#              ; Infinity
Print (notANum# <> notANum#) ; 1 (NaN != NaN)
