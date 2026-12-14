;;; -*- lexical-binding: t; -*-

(defun allowed-role-p (role)
  (and (member role '("admin" "editor" "viewer")) t))

(princ (format "editor=%S guest=%S\n"
               (allowed-role-p "editor")
               (allowed-role-p "guest")))
