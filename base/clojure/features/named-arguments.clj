(defn connect [& {:keys [host port tls]}]
  (let [scheme (if tls "https" "http")]
    (str scheme "://" host ":" port)))

(println (connect :tls true :port 443 :host "example.com"))
;; => https://example.com:443
