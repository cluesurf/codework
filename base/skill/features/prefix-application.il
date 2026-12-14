; Pure prefix operator-before-operand application in SKILL
(defun computeScaled (a b c)
  (times (plus a b) c)
)

(printf "%d\n" (computeScaled 3 4 5))
