(local ports {"http" 80 "https" 443 "ssh" 22})

(fn lookup-port [service]
  (. ports service))

(print (lookup-port "https"))
(print (lookup-port "ssh"))
