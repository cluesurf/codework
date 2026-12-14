(local configuration {:host "localhost" :port 8080})

(fn lookup [table-value key]
  (. table-value key))

(print (lookup configuration :port))
(print (= :port :port))
