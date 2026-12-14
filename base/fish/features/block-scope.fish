set -l total 10
set -l inner_total 0

begin
    set -l total 25
    set inner_total $total
end

echo "$inner_total, $total"
