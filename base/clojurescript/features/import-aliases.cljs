(ns app.main
  (:require [json-parser :refer [parse] :rename {parse parse-json}]
            [toml-parser :refer [parse] :rename {parse parse-toml}]))

(defn load-configs [json-text toml-text]
  {:json (parse-json json-text)
   :toml (parse-toml toml-text)})
