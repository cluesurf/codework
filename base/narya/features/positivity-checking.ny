-- Strictly positive recursion is accepted
def Tree : Type := data [
| node. (children : List Tree)
]

-- Negative self-reference is rejected by positivity checking:
-- def Bad : Type := data [ | wrap. (f : Bad -> Bool) ]
