(def ports {"http" 80
            "https" 443
            "ssh" 22})

(defn lookup-port [service]
  (get ports service))

(println (lookup-port "https")) ; => 443
(println (lookup-port "ssh"))   ; => 22
