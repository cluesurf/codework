#!/usr/bin/env -S emacs --script
;;; -*- lexical-binding: t; -*-
;; GNU Emacs skips line 1 when launched via --script.

(defun main ()
  (princ "ok\n"))

(main)
