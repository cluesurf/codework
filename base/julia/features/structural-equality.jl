struct Node
    label::String
    values::Vector{Int}
end

Base.:(==)(left::Node, right::Node) =
    left.label == right.label && left.values == right.values

first_node = Node("a", [1, 2])
second_node = Node("a", [1, 2])
third_node = Node("a", [1, 3])

println("first_node == second_node -> ", first_node == second_node)
println("first_node == third_node -> ", first_node == third_node)
println("tuple structural -> ", ("a", [1, 2]) == ("a", [1, 2]))
