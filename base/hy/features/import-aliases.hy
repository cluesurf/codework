(import json_parser [parse :as parse-json])
(import toml_parser [parse :as parse-toml])

(defn parse-both []
  #((parse-json "{}")
    (parse-toml "a = 1")))
