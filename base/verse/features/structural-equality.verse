tree_node := struct<computes>:
    Label : string = ""
    Values : []int = array{}

CompareNodes() : tuple(logic, logic) =
    First := tree_node{Label := "a", Values := array{1, 2}}
    Second := tree_node{Label := "a", Values := array{1, 2}}
    Third := tree_node{Label := "a", Values := array{1, 3}}
    Same := if (First = Second) then true else false
    Different := if (First = Third) then true else false
    (Same, Different)
