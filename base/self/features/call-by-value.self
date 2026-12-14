"Method parameters receive object references by value; rebinding does not alter caller"
(| parent* = traits oddball.
   addTenLocally: amount = (
       | local <- amount. |
       local: local + 10.
       local
   ).
   demo = (
       | price <- 50. updated = addTenLocally: price. |
       (list copyAddLast: updated) addLast: price
   ).
|)
