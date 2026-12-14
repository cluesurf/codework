(in-package "ACL2")

;; Without `:stobjs state`, ACL2 provides no primitive to read the clock,
;; filesystem, or environment inside this pure module.
(defun trim-spaces (chars)
  (declare (xargs :guard (character-listp chars)))
  (if (and (consp chars) (eql (car chars) #\Space))
      (trim-spaces (cdr chars))
      chars))

(defun downcase-chars (chars)
  (declare (xargs :guard (character-listp chars)))
  (if (endp chars)
      nil
      (cons (char-downcase (car chars))
            (downcase-chars (cdr chars)))))

(defun normalize-name (s)
  (declare (xargs :guard (stringp s)))
  (let* ((chars (coerce s 'list))
         (trimmed (reverse (trim-spaces (reverse (trim-spaces chars))))))
    (coerce (downcase-chars trimmed) 'string)))

(defthm normalize-name-sample
  (equal (normalize-name " Ada ") "ada"))
