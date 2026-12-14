re 0.1 compact
unit @local_infer

fn @summarize() -> int {
  %count = 42
  %scores = [1.5, 2.5]
  return %count + list.length(%scores)
}
