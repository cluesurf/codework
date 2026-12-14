;;; -*- lexical-binding: t; -*-
;; Embedded Emacs C module API (<emacs-module.h>):
;;   emacs_value form = env->funcall(env, env->intern(env, "read"), 1, &src);
;;   emacs_value val  = env->funcall(env, env->intern(env, "eval"), 1, &form);
;;   intmax_t result  = env->extract_integer(env, val); /* 42 */

(defun host-run-script (source)
  "Parse and evaluate SOURCE inside a clean lexical environment."
  (eval (car (read-from-string source)) t))

(princ (format "%d\n" (host-run-script "(* 6 7)")))
