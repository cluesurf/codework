read "code.mpl":

observations := [
    ["alpha", 10.0], ["alpha", 12.0], ["alpha", 14.0], ["alpha", 16.0], ["alpha", 18.0],
    ["beta", 2.0], ["beta", 4.0], ["beta", 6.0], ["beta", 8.0],
    ["gamma", 100.0], ["gamma", 100.0], ["gamma", 106.0]
]:

rows := GroupSummary(observations):
if nops(rows) <> 3 or
   rows[1][2] <> 5 or abs(rows[1][3] - 14.0) > 1e-6 or
   rows[2][2] <> 4 or abs(rows[2][4] - 5.0) > 1e-6 or
   rows[3][2] <> 3 or abs(rows[3][4] - 100.0) > 1e-6 then
    error "FAIL group summary mismatch";
end if:

for row in rows do
    printf("%s %d %.6f %.6f %.6f\n", row[1], row[2], row[3], row[4], row[5]):
end do:
