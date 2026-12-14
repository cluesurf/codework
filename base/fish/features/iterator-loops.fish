set -l words ant bear cat
set -l total 0
for word in $words
    set total (math "$total + "(string length -- $word))
end
echo $total
