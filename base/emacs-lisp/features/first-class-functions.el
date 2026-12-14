;;; -*- lexical-binding: t; -*-

(defun add-one (x)
  (+ x 1))

(defun square (x)
  (* x x))

(defun apply-all (functions value)
  (let ((current value))
    (dolist (operation functions current)
      (setq current (funcall operation current)))))

(princ (format "%d\n" (apply-all (list #'add-one #'square) 3)))
