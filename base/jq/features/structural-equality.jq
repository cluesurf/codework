def node($label; $children):
  { tag: "Node", label: $label, children: $children };

node("a"; [1, 2]) as $left
| node("a"; [1, 2]) as $right
| $left == $right
