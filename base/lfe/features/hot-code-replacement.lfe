(defmodule hot-code-replacement
  (export (start 1) (loop 1) (add 1) (upgrade 1)))

(defun start (initial-count)
  (spawn (MODULE) 'loop (list initial-count)))

(defun loop (count)
  (receive
    ((tuple 'add from)
     (let ((next (+ count (step))))
       (! from (tuple 'count next))
       (loop next)))
    ('upgrade
     ;; Qualified module call enters the newly loaded version with count intact.
     (hot-code-replacement:loop count))))

;; Version 1 returns 1; reload version 2 returning 10 via code:load_file/1.
(defun step () 10)

(defun add (pid)
  (! pid (tuple 'add (self)))
  (receive ((tuple 'count value) value)))

(defun upgrade (pid)
  (code:purge (MODULE))
  (code:load_file (MODULE))
  (! pid 'upgrade)
  'ok)
