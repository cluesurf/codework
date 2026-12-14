namespace Example {
    function ReadAt(nums : Int[], index : Int) : Int {
        return nums[index];
    }

    @EntryPoint()
    function Main() : Int {
        let nums = [10, 20, 30];
        let valid = ReadAt(nums, 2);
        // ReadAt(nums, 5); // runtime error: array index out of bounds
        return valid;
    }
}
