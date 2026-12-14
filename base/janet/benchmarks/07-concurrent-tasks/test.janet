(import ./code)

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

(defn main [& args]
  (when (< (length args) 4)
    (eprint "Usage: janet test.janet <base_url> <jobs_file> <concurrency>")
    (os/exit 1))
  (def endpoint (code/parse-base-url (args 1)))
  (def jobs (parse-jobs (args 2)))
  (def concurrency (max 1 (math/floor (or (scan-number (args 3)) 1))))
  (def results (code/run-concurrent-jobs endpoint jobs concurrency))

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
