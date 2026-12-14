read "code.mpl":

small := PrimeSieveSummary(10):
if small <> [4, 7, 17] then
    error "FAIL N=10 got %1", small;
end if:
printf("%d %d %d\n", small[1], small[2], small[3]):

medium := PrimeSieveSummary(10000):
if medium <> [1229, 9973, 5736396] then
    error "FAIL N=10000 got %1", medium;
end if:
printf("%d %d %d\n", medium[1], medium[2], medium[3]):
