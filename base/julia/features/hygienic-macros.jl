macro swap(first, second)
    quote
        temp = $(esc(first))
        $(esc(first)) = $(esc(second))
        $(esc(second)) = temp
    end
end

function run_swap()
    temp = 10
    other = 20
    @swap temp other
    return (temp, other)
end

println("after @swap temp other -> ", run_swap())
