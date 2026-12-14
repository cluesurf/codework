(defun parse-limit (args)
  (if (and args (car args))
      (parse-integer (car args))
      1000000))

(defun run-sieve (n)
  (declare (type fixnum n))
  (if (< n 2)
      (format t "0 0 0~%")
      (let ((is-prime (make-array (1+ n) :element-type 'bit :initial-element 1)))
        (declare (type simple-bit-vector is-prime))
        (setf (sbit is-prime 0) 0
              (sbit is-prime 1) 0)
        (loop for p fixnum from 2 while (<= (* p p) n) do
          (when (= (sbit is-prime p) 1)
            (loop for m fixnum from (* p p) to n by p do
              (setf (sbit is-prime m) 0))))
        (let ((count 0)
              (last-prime 0)
              (sum 0))
          (declare (type fixnum count last-prime)
                   (type integer sum))
          (loop for i fixnum from 2 to n do
            (when (= (sbit is-prime i) 1)
              (incf count)
              (setf last-prime i)
              (incf sum i)))
          (format t "~D ~D ~D~%" count last-prime sum)))))

(run-sieve (parse-limit (cdr sb-ext:*posix-argv*)))
(finish-output)
