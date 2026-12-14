indirect enum IntList {
    case empty
    case cons(Int, IntList)
}

func sumList(_ list: IntList) -> Int {
    switch list {
    case .empty:
        return 0
    case let .cons(head, tail):
        return head + sumList(tail)
    }
}

let list = IntList.cons(1, .cons(2, .cons(3, .empty)))
print(sumList(list))
print(sumList(.empty))
