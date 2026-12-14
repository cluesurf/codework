def uniqueTagCount(): Int32 =
    let tags = Set#{"red", "blue", "red", "green"};
    Set.size(tags)

def main(): Unit \ IO =
    println(uniqueTagCount())
