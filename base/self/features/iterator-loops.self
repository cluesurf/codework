"Iterate over collection elements with do: without index arithmetic"
(| parent* = traits oddball.
   totalWordLength = (
       | words = list copyRemoveAll. total <- 0. |
       words addLast: 'ant'.
       words addLast: 'bear'.
       words addLast: 'cat'.
       words do: [ | :word | total: total + word size ].
       total
   ).
|)
