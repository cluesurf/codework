(def configuration
  {:host "localhost"
   :port 8080})

(print (configuration :port)) # 8080
(print (= :port :port))       # true
(print (keyword? :host))      # true
