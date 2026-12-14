(ns duck-typing-demo)

(definterface Canine
  (speak []))

(definterface Automaton
  (speak []))

(deftype Dog []
  Canine
  (speak [_] "woof"))

(deftype Robot []
  Automaton
  (speak [_] "beep"))

(defn announce [speaker]
  (.speak speaker))

(println (announce (->Dog)))   ; => woof
(println (announce (->Robot))) ; => beep
