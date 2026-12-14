newtype TNode = MkNode(int a, int b) { a in [1 .. 20] and b in [1 .. 20] }
newtype TPair = MkPair(int first, TNode second) { first in [1 .. 20] }

from int x, int y, int z
where MkPair(x, MkNode(3, y)) = MkPair(10, MkNode(z, 20))
select x, y, z
