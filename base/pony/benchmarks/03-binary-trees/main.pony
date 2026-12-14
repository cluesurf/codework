class TreeNode
  let left: (TreeNode | None)
  let right: (TreeNode | None)

  new create(left': (TreeNode | None) = None, right': (TreeNode | None) = None) =>
    left = left'
    right = right'

actor Main
  new create(env: Env) =>
    var max_depth: U32 = 14
    try
      max_depth = env.args(1)?.u32()?
    end

    let min_depth: U32 = 4
    let effective_max: U32 = if max_depth < (min_depth + 2) then min_depth + 2 else max_depth end
    let stretch_depth: U32 = effective_max + 1

    let stretch_tree = _make_tree(stretch_depth)
    env.out.print(
      "stretch tree of depth " + stretch_depth.string() + "\t check: " + _check_tree(stretch_tree).string()
    )

    let long_lived_tree = _make_tree(effective_max)

    var depth: U32 = min_depth
    while depth <= effective_max do
      let iterations = U64(1) << (effective_max - depth + min_depth).u64()
      var total: U64 = 0
      var i: U64 = 0
      while i < iterations do
        total = total + _check_tree(_make_tree(depth))
        i = i + 1
      end
      env.out.print(
        iterations.string() + "\t trees of depth " + depth.string() + "\t check: " + total.string()
      )
      depth = depth + 2
    end

    env.out.print(
      "long lived tree of depth " + effective_max.string() + "\t check: " + _check_tree(long_lived_tree).string()
    )

  fun _make_tree(depth: U32): TreeNode =>
    if depth == 0 then
      TreeNode
    else
      TreeNode(_make_tree(depth - 1), _make_tree(depth - 1))
    end

  fun _check_tree(node: TreeNode): U64 =>
    match (node.left, node.right)
    | (let l: TreeNode, let r: TreeNode) => 1 + _check_tree(l) + _check_tree(r)
    else
      1
    end
