module FixpointRewrite

data Expr = var(str name) | zero() | add(Expr lhs, Expr rhs);

Expr simplifyZeros(Expr e) {
    solve (e) {
        e = visit (e) {
            case add(Expr x, zero()) => x
            case add(zero(), Expr x) => x
        };
    }
    return e;
}

Expr demo() = simplifyZeros(add(add(add(var("a"), zero()), add(zero(), var("b"))), zero()));
