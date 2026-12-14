; Uniform parenthesized S-expressions in Cadence SKILL
(defun factorial (n)
  (if (leqp n 1)
    1
    (times n (factorial (difference n 1)))
  )
)

(printf "%d\n" (factorial 5))
