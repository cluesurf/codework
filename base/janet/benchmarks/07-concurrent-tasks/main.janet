(defn parse-base-url [raw-url]
  (var rest (if (string/has-prefix? "http://" raw-url)
              (string/slice raw-url 7)
              raw-url))
  (def slash-idx (string/find "/" rest))
  (var authority rest)
  (var base-path "")
  (when slash-idx
    (set authority (string/slice rest 0 slash-idx))
    (set base-path (string/trimr (string/slice rest slash-idx) "/")))
  (def colon-idx (string/find ":" authority))
  (def host (if colon-idx (string/slice authority 0 colon-idx) authority))
  (def port (if colon-idx (string/slice authority (+ colon-idx 1)) "80"))
  {:host host :port port :host-header authority :base-path base-path})

(defn percent-encode [s]
  (def out @"")
  (each b s
    (if (or (and (>= b 65) (<= b 90))
            (and (>= b 97) (<= b 122))
            (and (>= b 48) (<= b 57))
            (= b 45) (= b 95) (= b 46) (= b 126))
      (buffer/push-byte out b)
      (buffer/push out (string/format "%%%02X" b))))
  (string out))

(defn decode-chunked [raw]
  (def out @"")
  (def len (length raw))
  (var pos 0)
  (var valid true)
  (var done false)
  (while (and (< pos len) valid (not done))
    (def crlf (string/find "\r\n" raw pos))
    (if (nil? crlf)
      (set valid false)
      (do
        (var size-str (string/trim (string/slice raw pos crlf)))
        (when-let [semi (string/find ";" size-str)]
          (set size-str (string/slice size-str 0 semi)))
        (def chunk-size (scan-number (string "0x" size-str)))
        (if (nil? chunk-size)
          (set valid false)
          (do
            (set pos (+ crlf 2))
            (if (= chunk-size 0)
              (set done true)
              (if (> (+ pos chunk-size) len)
                (set valid false)
                (do
                  (buffer/push out (string/slice raw pos (+ pos chunk-size)))
                  (+= pos chunk-size)
                  (when (and (<= (+ pos 2) len)
                             (= (raw pos) 13)
                             (= (raw (+ pos 1)) 10))
                    (+= pos 2))))))))))
  (if valid (string out) nil))

(defn parse-http-response [raw]
  (var sep-idx (string/find "\r\n\r\n" raw))
  (var sep-len 4)
  (when (nil? sep-idx)
    (set sep-idx (string/find "\n\n" raw))
    (set sep-len 2))
  (if (nil? sep-idx)
    [:timeout 0]
    (do
      (def headers (string/slice raw 0 sep-idx))
      (def raw-body (string/slice raw (+ sep-idx sep-len)))
      (def first-nl (or (string/find "\n" headers) (length headers)))
      (def status-line (string/trim (string/slice headers 0 first-nl)))
      (def sp1 (string/find " " status-line))
      (if (nil? sp1)
        [:timeout 0]
        (do
          (var code-start (+ sp1 1))
          (while (and (< code-start (length status-line))
                      (= (status-line code-start) 32))
            (++ code-start))
          (var code-end code-start)
          (while (and (< code-end (length status-line))
                      (>= (status-line code-end) 48)
                      (<= (status-line code-end) 57))
            (++ code-end))
          (def status-code (scan-number (string/slice status-line code-start code-end)))
          (cond
            (nil? status-code) [:timeout 0]
            (not= status-code 200) [:http-error status-code]
            (do
              (def lower-hdr (string/ascii-lower headers))
              (def chunked (and (string/find "transfer-encoding:" lower-hdr)
                                (string/find "chunked" lower-hdr)))
              (def body (if chunked (or (decode-chunked raw-body) raw-body) raw-body))
              (def trimmed (string/trim body))
              (def val (scan-number trimmed))
              (if (nil? val)
                [:timeout 0]
                [:ok val]))))))))

(defn parse-jobs [jobs-path]
  (def jobs @[])
  (each raw (string/split "\n" (slurp jobs-path))
    (def line (string/trim raw))
    (when (and (> (length line) 0) (not (string/has-prefix? "#" line)))
      (def parts (filter |(> (length $) 0) (string/split " " (string/replace-all "\t" " " line))))
      (when (>= (length parts) 2)
        (def id (parts 0))
        (def timeout-ms (scan-number (parts 1)))
        (when timeout-ms
          (array/push jobs {:id id :timeout-ms timeout-ms})))))
  jobs)

(defn execute-job [endpoint job]
  (var conn nil)
  (var outcome [:timeout 0])
  (try
    (ev/with-deadline (/ (job :timeout-ms) 1000)
      (set conn (net/connect (endpoint :host) (endpoint :port)))
      (def req (string "GET " (endpoint :base-path) "/job/" (percent-encode (job :id))
                       " HTTP/1.1\r\nHost: " (endpoint :host-header)
                       "\r\nConnection: close\r\n\r\n"))
      (net/write conn req)
      (def resp @"")
      (while (net/read conn 4096 resp))
      (set outcome (parse-http-response (string resp))))
    ([_err]
      (set outcome [:timeout 0])))
  (when conn
    (try (:close conn) ([_] nil)))
  {:id (job :id) :kind (outcome 0) :value (outcome 1)})

(defn main [& args]
  (when (< (length args) 4)
    (eprint "Usage: janet main.janet <base_url> <jobs_file> <concurrency>")
    (os/exit 1))
  (def endpoint (parse-base-url (args 1)))
  (def jobs (parse-jobs (args 2)))
  (def concurrency (max 1 (math/floor (or (scan-number (args 3)) 1))))
  (def n (length jobs))
  (def results (array/new-filled n nil))

  (when (> n 0)
    (def worker-count (min concurrency n))
    (def done (ev/chan worker-count))
    (var next-idx 0)
    (for _ 0 worker-count
      (ev/go
        (fn []
          (while (< next-idx n)
            (def idx next-idx)
            (++ next-idx)
            (put results idx (execute-job endpoint (jobs idx))))
          (ev/give done true))))
    (for _ 0 worker-count
      (ev/take done)))

  (sort results (fn [a b] (< (a :id) (b :id))))

  (var ok-count 0)
  (var fail-count 0)
  (var checksum (int/s64 0))
  (each item results
    (case (item :kind)
      :ok (do
            (++ ok-count)
            (set checksum (+ checksum (int/s64 (math/floor (item :value)))))
            (print (string/format "%s ok %.0f" (item :id) (item :value))))
      :http-error (do
                    (++ fail-count)
                    (print (string/format "%s http_error %.0f" (item :id) (item :value))))
      :timeout (do
                 (++ fail-count)
                 (print (string (item :id) " timeout")))))

  (print (string/format "completed %.0f failed %.0f checksum %s" ok-count fail-count (string checksum))))
