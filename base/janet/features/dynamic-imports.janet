(defn format-value [kind value]
  (def module-path
    (case kind
      "json" "./json"
      "yaml" "./yaml"
      (error (string "unknown format: " kind))))
  (def loaded-module (require module-path))
  (def render (get-in loaded-module ['render :value]))
  (render value))

(print (format-value "json" 7)) # 7
(print (format-value "yaml" 7)) # 7 (with trailing newline)
