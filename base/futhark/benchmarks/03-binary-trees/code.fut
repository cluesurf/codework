def tree_size (depth: i64) : i64 =
  (1i64 << (depth + 1)) - 1

def make_tree (depth: i64) : []i64 =
  replicate (tree_size depth) 1i64

def check_tree [m] (nodes: [m]i64) : i64 =
  if m == 0
  then 0i64
  else
    let stack = replicate m 0i64
    let (total, _, _) =
      loop (acc, sp, stack) = (0i64, 1i64, stack) while sp > 0 do
        let sp' = sp - 1
        let idx = stack[sp']
        let acc' = acc + nodes[idx]
        let left = 2 * idx + 1
        let right = 2 * idx + 2
        let (sp1, stack1) =
          if left < m
          then (sp' + 1, stack with [sp'] = left)
          else (sp', stack)
        let (sp2, stack2) =
          if right < m
          then (sp1 + 1, stack1 with [sp1] = right)
          else (sp1, stack1)
        in (acc', sp2, stack2)
    in total

def sum_trees (depth: i64) (iterations: i64) : i64 =
  loop total = 0i64 for _i < iterations do
    total + check_tree (make_tree depth)

def run_binary_trees (max_depth: i64) : (i64, []i64, i64) =
  let min_depth = 4i64
  let effective_max = i64.max (min_depth + 2) max_depth
  let stretch_depth = effective_max + 1
  let stretch_check = check_tree (make_tree stretch_depth)
  let long_lived = make_tree effective_max
  let steps = (effective_max - min_depth) / 2 + 1
  let depth_totals =
    loop totals = replicate steps 0i64 for s < steps do
      let depth = min_depth + s * 2
      let iterations = 1i64 << (effective_max - depth + min_depth)
      in totals with [s] = sum_trees depth iterations
  let long_lived_check = check_tree long_lived
  in (stretch_check, depth_totals, long_lived_check)
