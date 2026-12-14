(defmodule associative-arrays
  (export (lookup-updated-score 1) (demo 0)))

(defun lookup-updated-score (name)
  (let* ((scores (map "ada" 95 "lin" 88 "sam" 91))
         (updated (maps:put "lin" 92 scores)))
    (maps:get name updated)))

(defun demo ()
  (tuple (lookup-updated-score "lin")
         (lookup-updated-score "ada")))
