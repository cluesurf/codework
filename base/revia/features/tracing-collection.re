re 0.1 compact
unit @gc_demo

type @Node = record {
  label: text.utf8,
  next: option<@Node>
}

fn @demo_gc() -> text.utf8 {
  %tail = @Node { label: "tail", next: none }
  %middle = @Node { label: "middle", next: some(%tail) }
  %head = @Node { label: "head", next: some(%middle) }
  // Unreachable orphan cycle is reclaimed on collection while %head survives.
  %orphan_a = @Node { label: "a", next: none }
  %orphan_b = @Node { label: "b", next: some(%orphan_a) }
  runtime.collect_garbage()
  return %head.label
}
