set -l items 3 -1 4 -2 5
set -l total 0
for n in $items
    if test $n -lt 0
        continue
    end
    set total (math "$total + $n")
end
echo $total
