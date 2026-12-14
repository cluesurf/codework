(ns json-parser)
(defn parse [_input] "json_ok")

(ns toml-parser)
(defn parse [_input] "toml_ok")

(ns demo)

;; In separate files:
;; (:require [json-parser :refer [parse] :rename {parse parse-json}]
;;           [toml-parser :refer [parse] :rename {parse parse-toml}])
(refer 'json-parser :only '[parse] :rename '{parse parse-json})
(refer 'toml-parser :only '[parse] :rename '{parse parse-toml})

(println (parse-json "{}"))    ; => json_ok
(println (parse-toml "a = 1")) ; => toml_ok
