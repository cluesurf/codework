module StructuralEquality

type tree_node =
  | Node : label:string -> values:list int -> tree_node

let first : tree_node = Node "a" [1; 2]
let second : tree_node = Node "a" [1; 2]
let altered : tree_node = Node "a" [1; 3]

let equal_nodes : bool = first = second
let unequal_nodes : bool = first = altered

let verify_structural_eq () : Lemma
  (equal_nodes == true /\ unequal_nodes == false) = ()
