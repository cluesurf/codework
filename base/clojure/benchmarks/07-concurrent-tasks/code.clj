(import '[java.net URI URLEncoder]
        '[java.net.http HttpClient HttpRequest HttpResponse$BodyHandlers]
        '[java.nio.charset StandardCharsets]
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
                    (.timeout (Duration/ofMillis (Math/max (long 1) (long timeout-ms))))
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

(defn run-concurrent-jobs [^String base-url jobs ^long concurrency]
  (let [n-jobs (count jobs)
        worker-count (Math/min (int concurrency) (Math/max (int 1) (int n-jobs)))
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
    (vec (sort-by :id (vec results)))))
