(defclass ParseError [ValueError]
  "Raised when text cannot be parsed as an integer.")

(defclass ConfigError [RuntimeError]
  "Raised when a configuration setting is invalid.")

(defn parse-integer [text]
  (try
    (int text)
    (except [error ValueError]
      (raise (ParseError f"Bad integer: {text}") :from error))))

(defn load-config-port [text]
  (try
    (parse-integer text)
    (except [error ParseError]
      (raise (ConfigError f"Invalid port: {text}") :from error))))

(print (load-config-port "8080")) ; => 8080
(try
  (load-config-port "abc")
  (except [error ConfigError]
    (print (isinstance error.__cause__ ParseError)) ; => True
    (print error.__cause__)))
