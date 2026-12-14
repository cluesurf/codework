(def config {:host "localhost"
             :port 8080})

(println (:port config))           ; => 8080
(println (get config :host))       ; => localhost
(println (= :port :port))          ; => true
(println (identical? :port :port)) ; => true
