namespace Example {
    @EntryPoint()
    function Main() : (Int, Int, Int) {
        let rightAssoc = 2 ^ 3 ^ 2;
        let negatedPower = -2 ^ 2;
        let simplePower = 3 ^ 4;
        return (rightAssoc, negatedPower, simplePower);
    }
}
