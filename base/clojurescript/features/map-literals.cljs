(let [ports {"http" 80 "https" 443 "ssh" 22}]
  (assert (= (get ports "https") 443)))
