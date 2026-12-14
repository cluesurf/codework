(setv ports {"http" 80 "https" 443 "ssh" 22})

(defn lookup-port [service]
  (get ports service))

(print (lookup-port "https")) ; => 443
(print (lookup-port "ssh"))   ; => 22
