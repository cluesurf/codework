(defprotocol Account
  (deposit [this amount])
  (balance [this]))

(deftype BankAccount [owner state]
  Account
  (deposit [_ amount]
    (swap! state + amount))
  (balance [_]
    @state))

(defn make-account [owner initial-balance]
  (->BankAccount owner (atom initial-balance)))

(def alice (make-account "Alice" 100))
(def bob (make-account "Bob" 20))

(println (deposit alice 50)) ; => 150
(println (balance bob))      ; => 20
