Node = Struct.new(:left, :right)

def make_tree(depth)
  return Node.new(nil, nil) if depth == 0

  Node.new(make_tree(depth - 1), make_tree(depth - 1))
end

def check_tree(node)
  return 1 if node.left.nil? || node.right.nil?

  1 + check_tree(node.left) + check_tree(node.right)
end

def run_binary_trees(requested)
  min_depth = 4
  effective_max = [min_depth + 2, requested].max
  stretch_depth = effective_max + 1
  lines = []

  lines << "stretch tree of depth #{stretch_depth}\t check: #{check_tree(make_tree(stretch_depth))}"

  long_lived = make_tree(effective_max)

  depth = min_depth
  while depth <= effective_max
    iterations = 1 << (effective_max - depth + min_depth)
    total = 0
    iterations.times do
      total += check_tree(make_tree(depth))
    end
    lines << "#{iterations}\t trees of depth #{depth}\t check: #{total}"
    depth += 2
  end

  lines << "long lived tree of depth #{effective_max}\t check: #{check_tree(long_lived)}"
  lines
end
