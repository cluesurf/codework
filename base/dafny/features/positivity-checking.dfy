// Strictly positive recursive occurrence inside seq<Tree> is accepted.
datatype Tree = Node(children: seq<Tree>)

// A negative occurrence like `datatype Bad = Wrap(fn: Bad -> bool)` is rejected
// by Dafny's strict positivity checker to preserve logical soundness.
function CountNodes(t: Tree): nat
  decreases t
{
  1 + CountChildren(t.children)
}

function CountChildren(xs: seq<Tree>): nat
  decreases xs
{
  if |xs| == 0 then 0
  else CountNodes(xs[0]) + CountChildren(xs[1..])
}

method Main() {
  var tree := Node([Node([]), Node([Node([])])]);
  assert CountNodes(tree) == 4;
  print CountNodes(tree), "\n";
}
