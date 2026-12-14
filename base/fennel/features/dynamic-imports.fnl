(fn format-value [kind value]
  (local module-name (if (= kind "json") :json :yaml))
  (local formatter (require module-name))
  (formatter.render value))

(print (format-value "json" 7))
(print (format-value "yaml" 7))
