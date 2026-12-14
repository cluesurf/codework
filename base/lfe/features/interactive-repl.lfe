;; Start the LFE REPL (`lfe`) and evaluate expressions interactively:
;; lfe> (set x 21)
;; 21
;; lfe> (* x 2)
;; 42
(defmodule interactive-repl
  (export (demo 0)))

(defun demo ()
  (let ((x 21))
    (* x 2)))
