precedencegroup HighAddPrecedence {
    higherThan: AdditionPrecedence
    associativity: left
}

infix operator +++: HighAddPrecedence

func +++ (lhs: Int, rhs: Int) -> Int {
    lhs * rhs + 1
}

print(1 + 2 +++ 3)
print(2 +++ 3 + 1)
