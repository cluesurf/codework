---- MODULE StructuralEquality ----

Node(label, children) ==
    [tag |-> "Node", label |-> label, children |-> children]

Left == Node("a", <<1, 2>>)
Right == Node("a", <<1, 2>>)

AreEqual == Left = Right
====
