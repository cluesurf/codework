namespace Example {
    function LineTotal(unitPrice : Int, quantity : Int) : Int {
        return unitPrice * quantity;
    }

    @EntryPoint()
    function Main() : Int {
        // LineTotal("15", 3); // compile error: expected Int, found String
        return LineTotal(15, 3);
    }
}
