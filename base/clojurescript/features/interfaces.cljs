(defprotocol Greeter
  (greet [this name]))

(defrecord FriendlyGreeter []
  Greeter
  (greet [_ name]
    (str "Hello, " name "!")))

(defn welcome [greeter name]
  (greet greeter name))

(assert (= (welcome (->FriendlyGreeter) "Ada") "Hello, Ada!"))
