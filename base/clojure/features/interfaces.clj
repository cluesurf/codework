(defprotocol Greeter
  (greet [this person-name]))

(defrecord FriendlyGreeter []
  Greeter
  (greet [_ person-name]
    (str "Hello, " person-name "!")))

(def greeter (->FriendlyGreeter))

(println (greet greeter "Ada")) ; => Hello, Ada!
