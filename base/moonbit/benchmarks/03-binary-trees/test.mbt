fn main {
  let args = @env.args()
  let min_depth = 4
  let requested = if args.length() > 1 {
    @strconv.parse_int(args[1]) catch { _ => 14 }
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
