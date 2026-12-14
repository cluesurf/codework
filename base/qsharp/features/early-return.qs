namespace Example {
    function FirstEven(nums : Int[]) : Int {
        for num in nums {
            if num % 2 == 0 {
                return num;
            }
        }
        return -1;
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        return (FirstEven([1, 3, 8, 10]), FirstEven([1, 3, 5]));
    }
}
