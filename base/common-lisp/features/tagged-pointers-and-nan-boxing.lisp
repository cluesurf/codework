(defconstant +qnan-int-tag+ #x7FF8000100000000)
(defconstant +tag-mask+     #xFFFFFFFF00000000)

(defun double-to-bits (x)
  (if (zerop x) 0
      (multiple-value-bind (sig exp sign) (integer-decode-float (float x 1.0d0))
        (logior (if (< sign 0) (ash 1 63) 0)
                (ash (+ exp 52 1023) 52)
                (ldb (byte 52 0) sig)))))

(defun bits-to-double (bits)
  (if (zerop bits) 0.0d0
      (let ((sign (if (logbitp 63 bits) -1.0d0 1.0d0))
            (exp  (- (ldb (byte 11 52) bits) 1023 52))
            (sig  (logior (ash 1 52) (ldb (byte 52 0) bits))))
        (* sign (scale-float (float sig 1.0d0) exp)))))

(defun encode-int (n) (logior +qnan-int-tag+ (ldb (byte 32 0) n)))
(defun encode-float (x) (double-to-bits x))

(defun decode-value (word)
  (if (= (logand word +tag-mask+) +qnan-int-tag+)
      (let ((raw (ldb (byte 32 0) word)))
        (list :int (if (logbitp 31 raw) (- raw (ash 1 32)) raw)))
      (list :float (bits-to-double word))))

(format t "~A~%" (decode-value (encode-int 42)))
(format t "~A~%" (decode-value (encode-float 3.5d0)))
