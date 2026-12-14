Node: adt {
    name: string;
    next: cyclic ref Node;
};

createAndDropCycle() {
    a := ref Node("a", nil);
    b := ref Node("b", a);
    a.next = b;
    a = nil;
    b = nil;
    # Dis VM concurrent cycle collector reclaims the unreachable cycle
}
