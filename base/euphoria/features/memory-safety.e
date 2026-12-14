function sum_slice(sequence view)
    integer total = 0
    for i = 1 to length(view) do
        total += view[i]
    end for
    return total
end function

sequence values = {10, 20, 30, 40}
integer s = sum_slice(values[2..3])
values = append(values, 50)
printf(1, "SliceSum=%d Len=%d\n", {s, length(values)})
