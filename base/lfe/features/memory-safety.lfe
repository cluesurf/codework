;; Immutable per-process values prevent aliasing and dangling references
(defmodule memory-safety
  (export (main 0)))

(defun sum-slice (items)
  (lists:foldl (lambda (x acc) (+ x acc)) 0 items))

(defun main ()
  (let* ((items '(2 4 6))
         (total (sum-slice items))
         (updated (++ items '(8))))
    (io:format "sum=~p len=~p~n" (list total (length updated)))))
