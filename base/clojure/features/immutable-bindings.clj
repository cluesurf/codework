(defn next-available-port []
  (let [port 8080
        next-port (inc port)]
    ;; Local `let` bindings are immutable; Clojure provides no assignment
    ;; operator to mutate `port` in place.
    {:port port :next-port next-port}))

(println (next-available-port)) ; => {:port 8080, :next-port 8081}
