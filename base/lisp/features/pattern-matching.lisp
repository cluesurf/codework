; Requires the Trivia pattern-matching library: (ql:quickload :trivia)
(defun classify-score (score)
  (trivia:match score
    (100 "perfect")
    ((trivia:guard n (<= 80 n 99)) "strong")
    ((trivia:guard n (<= 60 n 79)) "passing")
    (_ "retry")))

(mapcar #'classify-score '(100 88 65 42))
