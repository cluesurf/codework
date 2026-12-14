(in-package "ACL2")

;; Inside Lisp string literals, backslash escapes \" and \\.
;; Line feeds are appended from the character literal #\Newline.
(defconst *greeting*
  (concatenate 'string
               "Hello, \"world\""
               (coerce (list #\Newline) 'string)))

(defthm greeting-content-and-length
  (and (stringp *greeting*)
       (equal (length *greeting*) 15)
       (equal (char *greeting* 7) #\")
       (equal (char *greeting* 14) #\Newline)))
