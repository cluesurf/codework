[indent=4]

class Node : Object
    prop readonly label : string
    construct (label : string)
        _label = label

init
    strong_node : Node? = new Node ("cache")
    weak_node : weak Node? = strong_node
    strong_node = null
    print ("cleared=%s", (weak_node == null).to_string ())
