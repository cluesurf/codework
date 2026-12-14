re 0.1 compact
unit @sigil_demo

// Revia prefixes unit-level declarations with @ and local bindings with %.
const @scores: list<int> = [10, 20]

type @Meta = record {
  active: int
}

fn @combined_total() -> int {
  %count = 2
  %meta = @Meta { active: 1 }
  %bonus = %meta.active - 1
  return %count + list.length(@scores) + %bonus
}
