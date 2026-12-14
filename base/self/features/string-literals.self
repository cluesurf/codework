"Single-quoted string literal with escaped quote and newline"
(| parent* = traits oddball.
   demo = (
       | greeting = 'Hello, "world"\n'. |
       greeting last = '\n'
   ).
|)
