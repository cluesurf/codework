(in-package "ACL2")
(include-book "std/util/define" :dir :system)
(include-book "std/strings/decimal" :dir :system)

(define connect (&key (host stringp)
                      (port natp)
                      (tls booleanp))
  :returns (url stringp)
  (concatenate 'string
               (if tls "https://" "http://")
               host
               ":"
               (str::natstr port)))

(defthm connect-named-args
  (equal (connect :tls t :port 443 :host "example.com")
         "https://example.com:443"))
