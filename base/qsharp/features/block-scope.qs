namespace Example {
    function BlockScopeDemo() : (Int, Int) {
        let total = 10;
        mutable innerTotal = 0;
        {
            let total = 25;
            set innerTotal = total;
        }
        return (innerTotal, total);
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        return BlockScopeDemo();
    }
}
