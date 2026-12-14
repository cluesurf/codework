;; Reader feature guards omit the inactive platform branch before compilation.
(defun platform-sep ()
  #+win32 "\\"
  #-win32 "/")

(format t "~S~%" (platform-sep))
