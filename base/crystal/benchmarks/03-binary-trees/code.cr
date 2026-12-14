class Node
  getter left : Node?
  getter right : Node?

  def initialize(@left : Node?, @right : Node?)
  end
end

def make_tree(depth : Int32) : Node
  return Node.new(nil, nil) if depth == 0

  Node.new(make_tree(depth - 1), make_tree(depth - 1))
end

def check_tree(node : Node) : Int64
  left = node.left
  right = node.right
  return 1_i64 if left.nil? || right.nil?

  1_i64 + check_tree(left) + check_tree(right)
end

def run_binary_trees(requested : Int32) : Array(String)
  min_depth = 4
  effective_max = Math.max(min_depth + 2, requested)
  stretch_depth = effective_max + 1

  lines = [] of String
  lines << "stretch tree of depth #{stretch_depth}\t check: #{check_tree(make_tree(stretch_depth))}"

  long_lived = make_tree(effective_max)

  depth = min_depth
  while depth <= effective_max
    iterations = 1_i64 << (effective_max - depth + min_depth)
    total = 0_i64
    iterations.times do
      total += check_tree(make_tree(depth))
    end
    lines << "#{iterations}\t trees of depth #{depth}\t check: #{total}"
    depth += 2
  end

  lines << "long lived tree of depth #{effective_max}\t check: #{check_tree(long_lived)}"
  lines
end
