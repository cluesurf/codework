(defun total-word-length (words)
  (loop for word in words
        sum (length word)))

(total-word-length '("ant" "bear" "cat"))
