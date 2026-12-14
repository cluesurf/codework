(load (merge-pathnames "code.lisp" *load-truename*))

(defun read-all-bytes (path)
  (with-open-file (stream path :direction :input :element-type '(unsigned-byte 8))
    (let* ((file-len (file-length stream))
           (raw (make-array file-len :element-type '(unsigned-byte 8))))
      (read-sequence raw stream)
      raw)))

(defun write-pgm-p5 (path w h pixels)
  (let* ((header-str (format nil "P5~%~D ~D~%255~%" w h))
         (header-bytes (make-array (length header-str) :element-type '(unsigned-byte 8))))
    (dotimes (i (length header-str))
      (setf (aref header-bytes i) (char-code (char header-str i))))
    (with-open-file (stream path
                            :direction :output
                            :element-type '(unsigned-byte 8)
                            :if-exists :supersede
                            :if-does-not-exist :create)
      (write-sequence header-bytes stream)
      (write-sequence pixels stream))))

(defun main ()
  (let ((args (cdr sb-ext:*posix-argv*)))
    (when (< (length args) 4)
      (format *error-output*
              "Usage: test.lisp <input_ppm> <output_pgm> <out_width> <out_height> [workers]~%")
      (sb-ext:exit :code 1))
    (let* ((input-path (first args))
           (output-path (second args))
           (out-w (parse-integer (third args)))
           (out-h (parse-integer (fourth args)))
           (raw (read-all-bytes input-path)))
      (multiple-value-bind (pixels min-u8 max-u8 mean pixel-sum)
          (process-image raw out-w out-h)
        (write-pgm-p5 output-path out-w out-h pixels)
        (format t "dimensions ~Dx~D min ~D max ~D mean ~,4F sum ~D~%"
                out-w out-h min-u8 max-u8 mean pixel-sum))))
  (finish-output))

(main)
