AppendValue(list: mut List[int], value: int): OutOfMemory!void {
    try list.Push(value)
}

export Main(sys: &System): OutOfMemory|WriteError!void {
    var nums := List[int].New(sys.arena)
    try nums.Push(3)
    try AppendValue(mut nums, 9)
    try sys.Print("{nums}\n", (nums: &nums))
}
