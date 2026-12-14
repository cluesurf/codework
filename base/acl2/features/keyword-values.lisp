(in-package "ACL2")

(defconst *config*
  '((:host . "localhost")
    (:port . 8080)))

(defun lookup-keyword (key config)
  (declare (xargs :guard (and (keywordp key) (alistp config))))
  (cdr (assoc-eq key config)))

(defthm keyword-lookup-samples
  (and (equal (lookup-keyword :port *config*) 8080)
       (eq :port :port)
       (keywordp :host)))
