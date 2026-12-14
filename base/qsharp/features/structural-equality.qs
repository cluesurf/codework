namespace Example {
    newtype Node = (String, Int[]);

    @EntryPoint()
    function Main() : (Bool, Bool) {
        let left = Node("a", [1, 2]);
        let same = Node("a", [1, 2]);
        let diff = Node("a", [1, 3]);
        return (left! == same!, left! == diff!);
    }
}
