"Assignable data slots use <- and update via the generated setter:"
(| parent* = traits oddball.
   demo = (
       | score <- 10. |
       score: score + 15.
       score: 40.
       score
   ).
|)
