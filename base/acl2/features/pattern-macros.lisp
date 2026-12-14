(in-package "ACL2")
(include-book "tools/pattern-match" :dir :system)

(defmacro unless-set (condition new-value current-value)
  (pattern-match (list condition new-value current-value)
    ((list cond-expr next-expr cur-expr)
     `(if (not ,cond-expr) ,next-expr ,cur-expr))))

(defun run-unless-demo ()
  (let* ((total 0)
         (total (unless-set nil 99 total))
         (total (unless-set t 0 total)))
    total))

(defthm unless-macro-result
  (equal (run-unless-demo) 99))
