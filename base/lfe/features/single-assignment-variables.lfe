(defmodule single-assignment-variables
  (export (verify 2) (demo 0)))

(defun match-existing (bound candidate)
  (case candidate
    (val (when (=:= val bound)) val)
    (other (erlang:error (tuple 'badmatch other)))))

(defun verify (consistent conflicting)
  (let* ((answer 42)
         (matched (match-existing answer consistent))
         (outcome (try
                    (match-existing answer conflicting)
                    (catch
                      ((tuple 'error (tuple 'badmatch val) _)
                       (tuple 'badmatch val))))))
    (tuple matched outcome)))

(defun demo ()
  (verify 42 99))
