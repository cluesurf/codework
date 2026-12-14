(defn is-allowed-role [role]
  (in role ["admin" "editor" "viewer"]))

(print (is-allowed-role "editor")) ; => True
(print (is-allowed-role "guest"))  ; => False
