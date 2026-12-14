(defn load-config-port [text]
  (try
    (Long/parseLong text)
    (catch NumberFormatException cause
      (throw (ex-info "Invalid config port"
                      {:type :config-error :input text}
                      cause)))))

(println (load-config-port "8080")) ; => 8080
(try
  (load-config-port "abc")
  (catch clojure.lang.ExceptionInfo err
    (println (ex-message err) "caused by" (.getSimpleName (class (ex-cause err))))))
