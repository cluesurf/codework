struct Node
  label: String
  next: Optional[Node]
end

def build_live_chain() -> Node
  tail = Node(label: "tail", next: none)
  middle = Node(label: "middle", next: some(tail))
  Node(label: "head", next: some(middle))
end

def main() -> Void
  head = build_live_chain()
  # Unreachable temporary cycles are reclaimed by the VM tracing GC.
  puts(head.label)
end
