(defun connect (&key host port tls)
  (format nil "~A://~A:~A"
          (if tls "https" "http")
          host
          port))

(format t "~S~%" (connect :tls t :port 443 :host "example.com"))
