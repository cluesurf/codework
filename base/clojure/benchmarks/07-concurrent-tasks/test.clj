(import '[java.io File]
        '[java.nio.charset StandardCharsets]
        '[java.nio.file Files])
(require '[clojure.string :as str])

(load-file (.getPath (File. (.getParentFile (.getCanonicalFile (File. ^String *file*))) "code.clj")))

(let [args (vec *command-line-args*)]
  (when (< (count args) 3)
    (binding [*out* *err*]
      (println "Usage: clojure -M test.clj <base_url> <jobs_file> <concurrency>"))
    (System/exit 1))
  (let [base-url (str/replace (nth args 0) #"/+$" "")
        jobs-path ^String (nth args 1)
        concurrency (Math/max (int 1) (Integer/parseInt (nth args 2)))
        lines (Files/readAllLines (.toPath (File. jobs-path)) StandardCharsets/UTF_8)
        jobs (vec
               (for [^String raw lines
                     :let [line (str/trim raw)]
                     :when (and (not (str/blank? line)) (not (str/starts-with? line "#")))
                     :let [parts (str/split line #"\s+")]
                     :when (>= (count parts) 2)]
                 {:id (nth parts 0) :timeout-ms (Long/parseLong (nth parts 1))}))
        sorted (run-concurrent-jobs base-url jobs concurrency)
        sb (StringBuilder.)]
    (loop [xs sorted
           ok-count 0
           fail-count 0
           checksum (long 0)]
      (if-let [res (first xs)]
        (case (:kind res)
          :ok (do
                (.append sb (str (:id res) " ok " (:value res) "\n"))
                (recur (rest xs) (inc ok-count) fail-count (+ checksum (long (:value res)))))
          :http-error (do
                        (.append sb (str (:id res) " http_error " (:status res) "\n"))
                        (recur (rest xs) ok-count (inc fail-count) checksum))
          (do
            (.append sb (str (:id res) " timeout\n"))
            (recur (rest xs) ok-count (inc fail-count) checksum)))
        (do
          (.append sb (str "completed " ok-count " failed " fail-count " checksum " checksum))
          (println (.toString sb))
          (flush))))))
