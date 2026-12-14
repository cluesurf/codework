(require :sb-bsd-sockets)

(sb-alien:define-alien-type pollfd
  (sb-alien:struct pollfd
    (fd sb-alien:int)
    (events sb-alien:short)
    (revents sb-alien:short)))

(sb-alien:define-alien-routine ("poll" c-poll) sb-alien:int
  (fds (* pollfd))
  (nfds sb-alien:unsigned-long)
  (timeout sb-alien:int))

(sb-alien:define-alien-routine ("signal" c-signal) sb-alien:long
  (sig sb-alien:int)
  (handler sb-alien:long))

(defconstant +pollin+ #x0001)
(defconstant +pollout+ #x0004)
(defconstant +pollerr+ #x0008)
(defconstant +pollhup+ #x0010)

(defstruct job
  id
  timeout-ms)

(defstruct job-result
  id
  kind
  detail)

(defstruct endpoint
  host-header
  base-path
  address
  port)

(defun now-ms ()
  (floor (* (get-internal-real-time) 1000) internal-time-units-per-second))

(defun ws-char-p (ch)
  (let ((c (char-code ch)))
    (or (= c 32) (<= 9 c 13))))

(defun trim-ws (s)
  (let* ((len (length s))
         (start 0)
         (end len))
    (loop while (and (< start end) (ws-char-p (char s start))) do (incf start))
    (loop while (and (> end start) (ws-char-p (char s (1- end)))) do (decf end))
    (subseq s start end)))

(defun split-ws (s)
  (let ((parts nil)
        (len (length s))
        (i 0))
    (loop while (< i len) do
      (loop while (and (< i len) (ws-char-p (char s i))) do (incf i))
      (let ((start i))
        (loop while (and (< i len) (not (ws-char-p (char s i)))) do (incf i))
        (when (> i start)
          (push (subseq s start i) parts))))
    (nreverse parts)))

(defun url-encode (s)
  (with-output-to-string (out)
    (let ((bytes (sb-ext:string-to-octets s :external-format :utf-8)))
      (dotimes (i (length bytes))
        (let ((b (aref bytes i)))
          (if (or (<= 65 b 90)
                  (<= 97 b 122)
                  (<= 48 b 57)
                  (= b 45)
                  (= b 95)
                  (= b 46)
                  (= b 126))
              (write-char (code-char b) out)
              (format out "%~2,'0X" b)))))))

(defun parse-base-url (raw-url)
  (let* ((rest (if (and (>= (length raw-url) 7)
                        (string= (subseq raw-url 0 7) "http://"))
                   (subseq raw-url 7)
                   raw-url))
         (slash-pos (position #\/ rest))
         (authority (if slash-pos (subseq rest 0 slash-pos) rest))
         (raw-path (if slash-pos (subseq rest slash-pos) ""))
         (base-path (string-right-trim "/" raw-path))
         (colon-pos (position #\: authority :from-end t))
         (host (if colon-pos (subseq authority 0 colon-pos) authority))
         (port (if colon-pos (parse-integer (subseq authority (1+ colon-pos))) 80))
         (address (or (ignore-errors (sb-bsd-sockets:make-inet-address host))
                      (sb-bsd-sockets:host-ent-address
                       (sb-bsd-sockets:get-host-by-name host)))))
    (make-endpoint :host-header authority
                   :base-path base-path
                   :address address
                   :port port)))

(defun poll-fd (fd events timeout-ms)
  (sb-alien:with-alien ((pfd pollfd))
    (setf (sb-alien:slot pfd 'fd) fd
          (sb-alien:slot pfd 'events) events
          (sb-alien:slot pfd 'revents) 0)
    (let ((rc (c-poll (sb-alien:addr pfd) 1 (max 1 timeout-ms))))
      (values rc (sb-alien:slot pfd 'revents)))))

(defun octets-to-ascii (octets)
  (let* ((len (length octets))
         (str (make-string len)))
    (dotimes (i len)
      (setf (char str i) (code-char (aref octets i))))
    str))

(defun decode-chunked (raw-body)
  (let ((len (length raw-body))
        (pos 0))
    (with-output-to-string (out)
      (loop while (< pos len) do
        (let ((line-end (search (coerce '(#\Return #\Newline) 'string) raw-body :start2 pos)))
          (unless line-end (return-from decode-chunked nil))
          (let* ((size-line (subseq raw-body pos line-end))
                 (semi (position #\; size-line))
                 (hex-part (trim-ws (if semi (subseq size-line 0 semi) size-line)))
                 (chunk-len (ignore-errors (parse-integer hex-part :radix 16))))
            (unless (and chunk-len (>= chunk-len 0))
              (return-from decode-chunked nil))
            (setf pos (+ line-end 2))
            (when (= chunk-len 0)
              (return))
            (when (> (+ pos chunk-len) len)
              (return-from decode-chunked nil))
            (write-string raw-body out :start pos :end (+ pos chunk-len))
            (incf pos chunk-len)
            (when (and (<= (+ pos 2) len)
                       (char= (char raw-body pos) #\Return)
                       (char= (char raw-body (1+ pos)) #\Newline))
              (incf pos 2))))))))

(defun parse-http-response (resp id)
  (let* ((crlf2 (coerce '(#\Return #\Newline #\Return #\Newline) 'string))
         (lf2 (coerce '(#\Newline #\Newline) 'string))
         (sep-pos (search crlf2 resp))
         (sep-len 4))
    (unless sep-pos
      (setf sep-pos (search lf2 resp)
            sep-len 2))
    (unless sep-pos
      (return-from parse-http-response (make-job-result :id id :kind :timeout :detail 0)))
    (let* ((headers (subseq resp 0 sep-pos))
           (nl-pos (position #\Newline headers))
           (first-line (if nl-pos (subseq headers 0 nl-pos) headers))
           (parts (split-ws first-line))
           (code (when (second parts) (ignore-errors (parse-integer (second parts))))))
      (unless code
        (return-from parse-http-response (make-job-result :id id :kind :timeout :detail 0)))
      (when (/= code 200)
        (return-from parse-http-response (make-job-result :id id :kind :http-error :detail code)))
      (let* ((raw-body (subseq resp (+ sep-pos sep-len)))
             (lower-hdr (string-downcase headers))
             (is-chunked (and (search "transfer-encoding:" lower-hdr)
                              (search "chunked" lower-hdr)))
             (body (if is-chunked (decode-chunked raw-body) raw-body)))
        (unless body
          (return-from parse-http-response (make-job-result :id id :kind :timeout :detail 0)))
        (let ((val (ignore-errors (parse-integer (trim-ws body)))))
          (if val
              (make-job-result :id id :kind :ok :detail val)
              (make-job-result :id id :kind :timeout :detail 0)))))))

(defun execute-job (ep job)
  (let* ((id (job-id job))
         (deadline (+ (now-ms) (job-timeout-ms job)))
         (sock (make-instance 'sb-bsd-sockets:inet-socket :type :stream :protocol :tcp)))
    (unwind-protect
        (handler-case
            (progn
              (setf (sb-bsd-sockets:non-blocking-mode sock) t)
              (handler-case
                  (sb-bsd-sockets:socket-connect sock (endpoint-address ep) (endpoint-port ep))
                (sb-bsd-sockets:operation-in-progress ()
                  (let ((rem (- deadline (now-ms))))
                    (when (<= rem 0)
                      (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                    (multiple-value-bind (rc revents)
                        (poll-fd (sb-bsd-sockets:socket-file-descriptor sock)
                                 (logior +pollout+ +pollerr+ +pollhup+)
                                 rem)
                      (declare (ignore revents))
                      (when (<= rc 0)
                        (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                      (sb-bsd-sockets:socket-peername sock)))))
              (setf (sb-bsd-sockets:non-blocking-mode sock) nil)
              (let* ((req-str (format nil "GET ~A/job/~A HTTP/1.1~C~CHost: ~A~C~CConnection: close~C~C~C~C"
                                      (endpoint-base-path ep)
                                      (url-encode id)
                                      #\Return #\Newline
                                      (endpoint-host-header ep)
                                      #\Return #\Newline
                                      #\Return #\Newline
                                      #\Return #\Newline))
                     (req-bytes (sb-ext:string-to-octets req-str :external-format :ascii))
                     (req-len (length req-bytes))
                     (sent 0)
                     (fd (sb-bsd-sockets:socket-file-descriptor sock)))
                (loop while (< sent req-len) do
                  (let ((rem (- deadline (now-ms))))
                    (when (<= rem 0)
                      (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                    (multiple-value-bind (rc revents)
                        (poll-fd fd (logior +pollout+ +pollerr+ +pollhup+) rem)
                      (when (or (<= rc 0) (zerop (logand revents +pollout+)))
                        (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                      (let* ((slice (if (= sent 0) req-bytes (subseq req-bytes sent)))
                             (wrote (sb-bsd-sockets:socket-send sock slice (length slice))))
                        (when (or (null wrote) (<= wrote 0))
                          (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                        (incf sent wrote)))))
                (let ((recv-buf (make-array 4096 :element-type '(unsigned-byte 8)))
                      (chunks nil))
                  (loop
                    (let ((rem (- deadline (now-ms))))
                      (when (<= rem 0)
                        (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                      (multiple-value-bind (rc revents)
                          (poll-fd fd (logior +pollin+ +pollerr+ +pollhup+) rem)
                        (declare (ignore revents))
                        (when (<= rc 0)
                          (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                        (multiple-value-bind (buf got peer)
                            (sb-bsd-sockets:socket-receive sock recv-buf 4096)
                          (declare (ignore buf peer))
                          (cond
                            ((null got)
                             (return-from execute-job (make-job-result :id id :kind :timeout :detail 0)))
                            ((= got 0)
                             (return))
                            (t
                             (push (octets-to-ascii (subseq recv-buf 0 got)) chunks)))))))
                  (parse-http-response (apply #'concatenate 'string (nreverse chunks)) id))))
          (error ()
            (make-job-result :id id :kind :timeout :detail 0)))
      (ignore-errors (sb-bsd-sockets:socket-close sock)))))

(defun load-jobs (path)
  (let ((jobs nil))
    (with-open-file (stream path :direction :input :external-format :utf-8)
      (loop for raw = (read-line stream nil nil)
            while raw do
        (let ((line (trim-ws raw)))
          (when (and (> (length line) 0) (char/= (char line 0) #\#))
            (let ((parts (split-ws line)))
              (when (>= (length parts) 2)
                (let ((timeout (ignore-errors (parse-integer (second parts)))))
                  (when timeout
                    (push (make-job :id (first parts) :timeout-ms timeout) jobs)))))))))
    (coerce (nreverse jobs) 'vector)))

(defun main ()
  (ignore-errors (c-signal 13 1))
  (let ((args (cdr sb-ext:*posix-argv*)))
    (when (< (length args) 3)
      (format *error-output* "Usage: main.lisp <base_url> <jobs_file> <concurrency>~%")
      (sb-ext:exit :code 1))
    (let* ((ep (parse-base-url (first args)))
           (jobs (load-jobs (second args)))
           (concurrency (max 1 (parse-integer (third args))))
           (n-jobs (length jobs))
           (results (make-array n-jobs))
           (worker-count (min concurrency n-jobs)))
      (when (> worker-count 0)
        #+sb-thread
        (let ((next-idx 0)
              (mtx (sb-thread:make-mutex))
              (threads nil))
          (dotimes (_ worker-count)
            (declare (ignore _))
            (push
             (sb-thread:make-thread
              (lambda ()
                (loop
                  (let ((idx nil))
                    (sb-thread:with-mutex (mtx)
                      (when (< next-idx n-jobs)
                        (setf idx next-idx)
                        (incf next-idx)))
                    (unless idx (return))
                    (setf (aref results idx) (execute-job ep (aref jobs idx)))))))
             threads))
          (dolist (th threads)
            (sb-thread:join-thread th)))
        #-sb-thread
        (dotimes (idx n-jobs)
          (setf (aref results idx) (execute-job ep (aref jobs idx)))))
      (setf results (sort results #'string< :key #'job-result-id))
      (let ((completed 0)
            (failed 0)
            (checksum 0))
        (dotimes (i n-jobs)
          (let ((r (aref results i)))
            (case (job-result-kind r)
              (:ok
               (incf completed)
               (incf checksum (job-result-detail r))
               (format t "~A ok ~D~%" (job-result-id r) (job-result-detail r)))
              (:http-error
               (incf failed)
               (format t "~A http_error ~D~%" (job-result-id r) (job-result-detail r)))
              (otherwise
               (incf failed)
               (format t "~A timeout~%" (job-result-id r))))))
        (format t "completed ~D failed ~D checksum ~D~%" completed failed checksum))))
  (finish-output))

(main)
