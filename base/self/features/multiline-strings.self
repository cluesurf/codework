"Single-quoted strings preserve literal newlines across source lines"
(| parent* = traits oddball.
   address = (
       'Line 1
Line 2'
   ).
|)
