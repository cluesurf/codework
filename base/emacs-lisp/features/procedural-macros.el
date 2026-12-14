;;; -*- lexical-binding: t; -*-

(defmacro define-getters (type-name &rest fields)
  "Generate a constructor and get-FIELD accessors for TYPE-NAME."
  (let ((constructor (intern (format "make-%s" type-name)))
        (index 0)
        (forms nil))
    (push `(defun ,constructor ,fields (vector ,@fields)) forms)
    (dolist (field fields)
      (let ((getter (intern (format "%s-get-%s" type-name field)))
            (slot index))
        (push `(defun ,getter (instance) (aref instance ,slot)) forms))
      (setq index (1+ index)))
    `(progn ,@(nreverse forms))))

(define-getters point x y)

(let ((point-value (make-point 3 8)))
  (princ (format "x=%d y=%d\n"
                 (point-get-x point-value)
                 (point-get-y point-value))))
