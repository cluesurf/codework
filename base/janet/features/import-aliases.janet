(import ./json-parser :as json)
(import ./toml-parser :as toml)

(def parse-json json/parse)
(def parse-toml toml/parse)

(print (parse-json "{}"))    # json_ok
(print (parse-toml "a = 1")) # toml_ok
