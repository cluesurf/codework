;; Uses the standard Trivia library for structural pattern matching.
(asdf:load-system :trivia)

(defun classify-score (score)
  (trivia:match score
    (100 "perfect")
    ((trivia:guard n (<= 80 n 99)) "strong")
    ((trivia:guard n (<= 60 n 79)) "passing")
    (_ "retry")))

(dolist (score '(100 88 65 42))
  (format t "~A -> ~S~%" score (classify-score score)))
