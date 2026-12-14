pub struct Node {
  value :: i64
}

pub struct ArenaDemo {
  pub fn build_tokens(arena :: Zap.Arena) -> i64 {
    a = Zap.Arena.alloc(arena, %Node{value: 10})
    b = Zap.Arena.alloc(arena, %Node{value: 20})
    c = Zap.Arena.alloc(arena, %Node{value: 30})
    a.value + b.value + c.value
  }

  pub fn main(_args :: [String]) -> u8 {
    arena = Zap.Arena.init(4096)
    total = build_tokens(arena)
    Zap.Arena.reset(arena)
    "#{total}" |> IO.puts()
    0
  }
}
