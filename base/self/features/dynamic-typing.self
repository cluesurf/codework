"Slots carry no static type declarations; values carry runtime behavior"
(| parent* = traits oddball.
   demo = (
       | slot <- 10. sum <- 0. len <- 0. |
       sum: slot + 5.
       slot: 'ten'.
       len: slot size.
       (list copyAddLast: sum) addLast: len
   ).
|)
