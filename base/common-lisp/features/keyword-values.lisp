;; Keyword symbols self-evaluate and compare in constant time by identity.
(defun lookup (config key)
  (getf config key))

(let ((config (list :host "localhost" :port 8080)))
  (format t "port:  ~A~%" (lookup config :port))
  (format t "equal: ~A~%" (eq :port :port))
  (format t "kind:  ~A~%" (keywordp :port)))
