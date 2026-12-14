require "weakref"

Node = Struct.new(:name)

def upgrade(weak_node)
  weak_node.__getobj__
rescue WeakRef::RefError
  nil
end

def create_temporary_weak_node
  strong = Node.new("cache")
  weak = WeakRef.new(strong)
  puts upgrade(weak)&.name
  weak
end

weak_node = create_temporary_weak_node
GC.start(full_mark: true, immediate_sweep: true)
p upgrade(weak_node)
