"Initialize immutable slot tier directly from nested ifTrue:False: expressions"
(| parent* = traits oddball.
   classifyTemp: temp = (
       | tier = temp >= 30
           ifTrue: [ 'hot' ]
           False: [ temp >= 15 ifTrue: [ 'mild' ] False: [ 'cold' ] ]. |
       tier
   ).
|)
