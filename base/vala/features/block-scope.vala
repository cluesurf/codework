int total = 10;

struct ScopePair {
    public int inner;
    public int outer;
}

ScopePair block_scope_demo () {
    int inner_total = 0;
    {
        int total = 25;
        inner_total = total;
    }
    return ScopePair () { inner = inner_total, outer = total };
}

void main () {
    var result = block_scope_demo ();
    print ("(%d, %d)\n", result.inner, result.outer);
}
