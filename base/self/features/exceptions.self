"Raise failure via IfFail: handler block and fall back to 0 on non-positive input"
(| parent* = traits oddball.
   parsePositive: text IfFail: failBlock = (
       | n = text asIntegerIfFail: [ ^ failBlock value ]. |
       n <= 0 ifTrue: [ ^ failBlock value ].
       n
   ).
   safeParse: text = ( parsePositive: text IfFail: [ 0 ] ).
|)
