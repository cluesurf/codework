enum Node with Eq {
    case Node(String, List[Int32])
}

def main(): Unit \ IO =
    let first = Node.Node("a", List#{1, 2});
    let second = Node.Node("a", List#{1, 2});
    let different = Node.Node("a", List#{1, 3});
    println(first == second);
    println(first == different)
