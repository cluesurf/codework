function scoped_sum()::Int
    first_part = Ref(0)
    second_part = Ref(0)
    @sync begin
        @async first_part[] = 2 * 21
        @async second_part[] = 1 + 1
    end
    return first_part[] + second_part[]
end

println("scoped_sum() -> ", scoped_sum())
