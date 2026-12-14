"SmallInt overflows transparently promote to arbitrary-precision bigInt"
(| parent* = traits oddball.
   demo = (
       | bigPow = 2 power: 100. fact30 = 30 factorial. |
       (list copyAddLast: bigPow) addLast: fact30
   ).
|)
