module PeanoRewrite

data Nat = zero() | s(Nat n) | add(Nat lhs, Nat rhs);

Nat normalize(Nat expr) {
    return innermost visit (expr) {
        case add(zero(), Nat y) => y
        case add(s(Nat x), Nat y) => s(add(x, y))
    };
}

Nat demoTwoPlusOne() = normalize(add(s(s(zero())), s(zero())));
