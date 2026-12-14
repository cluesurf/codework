(defun resolve-port (raw)
  (let ((port (block cfg
                (when (zerop (length raw))
                  (return-from cfg 8080))
                (parse-integer raw))))
    port))

(format t "~A~%" (resolve-port ""))
(format t "~A~%" (resolve-port "9000"))
