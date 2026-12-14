FirstOrDefault[T: Plain](items: []T, fallback: T): T {
    if items.Len() == 0 {
        return fallback
    }
    return items[0]
}

export Main(sys: &System): WriteError!void {
    nums := [10, 20]
    empty := List[str].New(sys.arena)
    first_num := FirstOrDefault(nums[..], 0)
    first_text := FirstOrDefault(empty[..], "none")
    try sys.Print("{first_num} {first_text}\n", (first_num, first_text))
}
