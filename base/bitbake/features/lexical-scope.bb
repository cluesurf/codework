# Nested functions inside BitBake Python blocks capture outer bindings lexically
python do_check_lexical_scope() {
    base = 10

    def addBase(x):
        return x + base

    def callWithShadow():
        base = 100
        return addBase(5)

    result = callWithShadow()
    assert result == 15
    bb.note(f"lexical result: {result}")
}
addtask check_lexical_scope
