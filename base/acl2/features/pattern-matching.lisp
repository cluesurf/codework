(in-package "ACL2")
(include-book "tools/pattern-match" :dir :system)

(defun classify-score (score)
  (declare (xargs :guard (integerp score)))
  (pattern-match score
    (100 "perfect")
    (& (cond ((and (<= 80 score) (<= score 99)) "strong")
             ((and (<= 60 score) (<= score 79)) "passing")
             (t "retry")))))

(defthm classify-score-samples
  (and (equal (classify-score 100) "perfect")
       (equal (classify-score 88) "strong")
       (equal (classify-score 65) "passing")
       (equal (classify-score 42) "retry")))
