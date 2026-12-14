function shadow_demo()
    integer total = 10
    integer inner_total = 0
    if 1 then
        integer total = 25
        inner_total = total
    end if
    return {inner_total, total}
end function

sequence pair = shadow_demo()
printf(1, "Inner=%d Outer=%d\n", {pair[1], pair[2]})
