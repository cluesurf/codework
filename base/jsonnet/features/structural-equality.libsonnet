local makeNode(label, children) = {
  label: label,
  children: children,
};

local left = makeNode('a', [1, 2]);
local same = makeNode('a', [1, 2]);
local different = makeNode('a', [1, 3]);

{
  equalTrees: left == same,             // true
  differentTrees: left == different,    // false
}
