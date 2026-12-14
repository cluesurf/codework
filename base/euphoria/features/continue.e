sequence items = {3, -1, 4, -2, 5}
integer total = 0

for i = 1 to length(items) do
    if items[i] < 0 then
        continue
    end if
    total += items[i]
end for

printf(1, "%d\n", {total})
