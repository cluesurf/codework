;; Double-quoted string literals preserve literal newlines directly in source.
(let* ((address "Line 1
Line 2")
       (line-count (1+ (count #\Newline address))))
  (format t "~A~%" address)
  (format t "lines: ~A~%" line-count))
