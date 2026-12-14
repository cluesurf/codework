(in-package "ACL2")

(defpkg "CSV" *acl2-exports*)
(defpkg "TSV" *acl2-exports*)

(defun csv::format-row (fields)
  (declare (xargs :guard (string-listp fields)))
  (if (endp fields)
      ""
      (if (endp (cdr fields))
          (car fields)
          (concatenate 'string (car fields) "," (csv::format-row (cdr fields))))))

(defun tsv::format-row (fields)
  (declare (xargs :guard (string-listp fields)))
  (if (endp fields)
      ""
      (if (endp (cdr fields))
          (car fields)
          (concatenate 'string (car fields)
                       (coerce (list #\Tab) 'string)
                       (tsv::format-row (cdr fields))))))

(defthm qualified-namespace-calls
  (and (equal (csv::format-row '("a" "b")) "a,b")
       (equal (tsv::format-row '("a" "b"))
              (concatenate 'string "a" (coerce (list #\Tab) 'string) "b"))))
