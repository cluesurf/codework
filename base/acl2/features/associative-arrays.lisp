(in-package "ACL2")

(defconst *initial-scores*
  '(("ada" . 95)
    ("lin" . 88)
    ("sam" . 91)))

(defun lookup-updated-score (name)
  (declare (xargs :guard (stringp name)))
  (let ((updated (put-assoc-equal "lin" 92 *initial-scores*)))
    (cdr (assoc-equal name updated))))

(defthm associative-array-samples
  (and (equal (lookup-updated-score "lin") 92)
       (equal (lookup-updated-score "ada") 95)))
