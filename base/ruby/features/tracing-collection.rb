require "weakref"

Node = Struct.new(:value, :next_node)

def build_orphan_cycle
  orphan_a = Node.new("orphan_a", nil)
  orphan_b = Node.new("orphan_b", orphan_a)
  orphan_a.next_node = orphan_b
  [WeakRef.new(orphan_a), WeakRef.new(orphan_b)]
end

tail = Node.new("tail", nil)
middle = Node.new("middle", tail)
head = Node.new("head", middle)

weak_a, weak_b = build_orphan_cycle
GC.start(full_mark: true, immediate_sweep: true)

puts head.next_node.next_node.value
puts weak_a.weakref_alive? ? true : false
puts weak_b.weakref_alive? ? true : false
