(def config
  {:host "localhost"
   :port 8080})

(assert (= (:port config) 8080))
(assert (not= :port "port"))
