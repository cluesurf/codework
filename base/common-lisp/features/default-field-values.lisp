(defstruct server-options
  (host "localhost" :type string)
  (port 8080 :type integer)
  (tls nil :type boolean))

(let ((opts (make-server-options :port 9000)))
  (format t "host=~S port=~A tls=~A~%"
          (server-options-host opts)
          (server-options-port opts)
          (server-options-tls opts)))
