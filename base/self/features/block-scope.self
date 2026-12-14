"Block-local slot shadows outer total without modifying it"
(| parent* = traits oddball.
   demo = (
       | total = 10. innerTotal <- nil. |
       innerTotal: [ | total = 25. | total ] value.
       (list copyAddLast: innerTotal) addLast: total
   ).
|)
