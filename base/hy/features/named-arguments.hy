(defn connect [host port tls]
  (setv scheme (if tls "https" "http"))
  f"{scheme}://{host}:{port}")

(setv endpoint (connect :tls True :port 443 :host "example.com"))
(print endpoint) ; => https://example.com:443
