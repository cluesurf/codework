(set-logic ALL)
(declare-datatype TrafficLight ((Red) (Yellow) (Green)))
(define-fun nextLight ((light TrafficLight)) TrafficLight
  (match light (
    (Red Green)
    (Green Yellow)
    (Yellow Red))))
(assert (= (nextLight Red) Green))
(assert (= (nextLight Green) Yellow))
(assert (= (nextLight Yellow) Red))
(check-sat)
