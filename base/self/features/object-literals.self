"Inline object literal with data slots and a method slot"
(| parent* = traits oddball.
   demo = (
       | user = (|
           name = 'Ada'.
           role = 'admin'.
           greet = ( 'Hello, ', name ).
       |). |
       user greet
   ).
|)
