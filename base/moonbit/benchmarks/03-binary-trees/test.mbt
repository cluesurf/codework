fn parse_int_or(s : String, fallback : Int) -> Int {
  let len = s.length()
  if len == 0 {
    return fallback
  }
  let mut i = 0
  let mut neg = false
  let first = s.code_unit_at(0).to_int()
  if first == 45 {
    neg = true
    i = 1
  } else if first == 43 {
    i = 1
  }
  if i >= len {
    return fallback
  }
  let mut val = 0
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c < 48 || c > 57 {
      return fallback
    }
    val = val * 10 + (c - 48)
    i = i + 1
  }
  if neg { -val } else { val }
}

fn main {
  let args = @env.args()
  let min_depth = 4
  let requested = if args.length() > 1 {
    parse_int_or(args[1], 14)
  } else {
    14
  }
  let effective_max = if requested < min_depth + 2 {
    min_depth + 2
  } else {
    requested
  }
  let stretch_depth = effective_max + 1

  let stretch = make_tree(stretch_depth)
  println("stretch tree of depth \{stretch_depth}\t check: \{check_tree(stretch)}")

  let long_lived = make_tree(effective_max)

  let mut depth = min_depth
  while depth <= effective_max {
    let iterations = 1L << (effective_max - depth + min_depth)
    let total = run_depth(depth, iterations)
    println("\{iterations}\t trees of depth \{depth}\t check: \{total}")
    depth = depth + 2
  }

  println("long lived tree of depth \{effective_max}\t check: \{check_tree(long_lived)}")
}
