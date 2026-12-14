sub outer-multiply(@rows, @columns) {
    ((@rows X* @columns).rotor(@columns.elems).map(*.Array)).Array
}

sub outer-add(@rows, @columns) {
    ((@rows X+ @columns).rotor(@columns.elems).map(*.Array)).Array
}

say outer-multiply([1, 2, 3], [10, 20, 30]).raku;
say outer-add([1, 2], [10, 20]).raku;
