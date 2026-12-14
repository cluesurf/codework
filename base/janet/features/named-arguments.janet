(defn connect [&named host port tls]
  (def scheme (if tls "https" "http"))
  (string/format "%s://%s:%d" scheme host port))

(print (connect :tls true :port 443 :host "example.com"))
