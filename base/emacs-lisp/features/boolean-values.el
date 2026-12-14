;;; -*- lexical-binding: t; -*-

(let ((is-ready t)
      (has-error nil))
  (princ (format "and=%S or=%S comparison=%S\n"
                 (and is-ready (not has-error))
                 (or (not is-ready) has-error)
                 (or nil (> 3 5))))
  (princ (format "booleanp-t=%S booleanp-1=%S one-truthy=%S\n"
                 (booleanp t)
                 (booleanp 1)
                 (if 1 t nil))))
