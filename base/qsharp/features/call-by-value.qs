namespace Example {
    function AddTenLocally(amount : Int) : Int {
        mutable localAmount = amount;
        set localAmount = localAmount + 10;
        return localAmount;
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        let price = 50;
        let updated = AddTenLocally(price);
        return (updated, price);
    }
}
