|| Built-in = compares algebraic values and nested lists structurally
node ::= Node [char] [num]

left :: node
left = Node "a" [1, 2]

right :: node
right = Node "a" [1, 2]

are_equal :: bool
are_equal = left = right
