struct Node[r] {
    value: Int32,
    next: Option[Node[r]]
}

// Returning `first` out of `region rc` fails compilation because `Node[rc]` cannot escape `rc`.
def sumScopedNodes(): Int32 =
    region rc {
        let second = new Node @ rc { value = 8, next = None };
        let first = new Node @ rc { value = 7, next = Some(second) };
        let tailValue = match first->next {
            case Some(node) => node->value
            case None       => 0
        };
        first->value + tailValue
    }

def main(): Unit \ IO =
    println(sumScopedNodes())
