require "weak_ref"

class Node
  getter value : String
  property next : Node?

  def initialize(@value : String, @next : Node? = nil)
  end
end

head = Node.new("head", Node.new("middle", Node.new("tail")))

def make_orphan_cycle : {WeakRef(Node), WeakRef(Node)}
  a = Node.new("orphanA")
  b = Node.new("orphanB")
  a.next = b
  b.next = a
  {WeakRef.new(a), WeakRef.new(b)}
end

ref_a, ref_b = make_orphan_cycle
GC.collect

puts head.next.try(&.next).try(&.value)
puts "orphans_alive=#{!ref_a.value.nil?},#{!ref_b.value.nil?}"
