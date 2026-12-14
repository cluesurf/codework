(local target {:host "db"})
(local accessed-keys [])

(local proxy
  (setmetatable {}
    {:__index
     (fn [_ key]
       (table.insert accessed-keys key)
       (local value (. target key))
       (if (not= value nil)
           value
           (.. "missing:" (tostring key))))}))

(print proxy.host)
(print proxy.port)
(print (table.concat accessed-keys ", "))
