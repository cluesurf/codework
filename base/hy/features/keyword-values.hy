(setv configuration {:host "localhost" :port 8080})

(print (get configuration :port)) ; => 8080
(print (= :port :port))           ; => True
(print (!= :port "port"))         ; => True
