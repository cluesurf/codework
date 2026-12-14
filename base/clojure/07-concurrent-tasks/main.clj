(import '[java.io File]
        '[java.net URI URLEncoder]
        '[java.net.http HttpClient HttpRequest HttpResponse$BodyHandlers]
        '[java.nio.charset StandardCharsets]
        '[java.nio.file Files]
        '[java.time Duration]
        '[java.util ArrayList]
        '[java.util.concurrent Callable Executors Future]
        '[java.util.concurrent.atomic AtomicInteger])
(require '[clojure.string :as str])

(defn run-job [^HttpClient client ^String base-url job]
  (let [job-id ^String (:id job)
        timeout-ms (long (:timeout-ms job))
        encoded-id (.replace (URLEncoder/encode job-id StandardCharsets/UTF_8) "+" "%20")
        request (-> (HttpRequest/newBuilder)
                    (.uri (URI/create (str base-url "/job/" encoded-id)))
                    (.timeout (Duration/ofMillis (Math/max 1 timeout-ms)))
                    (.GET)
                    (.build))]
    (try
      (let [response (.send client request (HttpResponse$BodyHandlers/ofString StandardCharsets/UTF_8))
            status (.statusCode response)]
        (if (not= status 200)
          {:id job-id :kind :http-error :status status}
          {:id job-id :kind :ok :value (Long/parseLong (str/trim (.body response)))}))
      (catch Exception _
        (try
          (Thread/sleep 5)
          (catch InterruptedException _
            (.interrupt (Thread/currentThread))))
        {:id job-id :kind :timeout}))))

(let [args (vec *command-line-args*)]
  (when (< (count args) 3)
    (binding [*out* *err*]
      (println "Usage: clojure -M main.clj <base_url> <jobs_file> <concurrency>"))
    (System/exit 1))
  (let [base-url (str/replace (nth args 0) #"/+$" "")
        jobs-path ^String (nth args 1)
        concurrency (Math/max 1 (Integer/parseInt (nth args 2)))
        lines (Files/readAllLines (.toPath (File. jobs-path)) StandardCharsets/UTF_8)
        jobs (vec
               (for [^String raw lines
                     :let [line (str/trim raw)]
                     :when (and (not (str/blank? line)) (not (str/starts-with? line "#")))
                     :let [parts (str/split line #"\s+")]
                     :when (>= (count parts) 2)]
                 {:id (nth parts 0) :timeout-ms (Long/parseLong (nth parts 1))}))
        n-jobs (count jobs)
        worker-count (Math/min concurrency (Math/max 1 n-jobs))
        results (object-array n-jobs)
        next-idx (AtomicInteger. 0)
        client (-> (HttpClient/newBuilder)
                   (.connectTimeout (Duration/ofSeconds 5))
                   (.build))
        executor (Executors/newFixedThreadPool worker-count)]
    (try
      (let [tasks (ArrayList. worker-count)]
        (dotimes [_ worker-count]
          (.add tasks
                (reify Callable
                  (call [_]
                    (loop []
                      (let [idx (.getAndIncrement next-idx)]
                        (when (< idx n-jobs)
                          (aset results idx (run-job client base-url (nth jobs idx)))
                          (recur))))
                    nil))))
        (doseq [^Future f (.invokeAll executor tasks)]
          (.get f)))
      (finally
        (.shutdown executor)
        (try
          (.close client)
          (catch Throwable _ nil))))
    (let [sorted (sort-by :id (vec results))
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
            (flush)))))))
