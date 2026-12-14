"Blocks are ordinary objects stored in collections and invoked via value:"
(| parent* = traits oddball.
   demo = (
       | ops = vector copySize: 2. result <- 3. |
       ops at: 0 Put: [ | :x | x + 1 ].
       ops at: 1 Put: [ | :x | x * x ].
       ops do: [ | :fn | result: fn value: result ].
       result
   ).
|)
