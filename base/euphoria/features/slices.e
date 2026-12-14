sequence elements = {10, 20, 30, 40, 50}
sequence middle = elements[2..4]
integer total = 0

for i = 1 to length(middle) do
    total += middle[i]
end for

printf(1, "Sum=%d\n", {total})
