# CodeTools:-Profiling instruments procedures directly inside the Maple runtime.
Fib := proc(n::nonnegint)
    if n <= 1 then
        return n;
    end if;
    return Fib(n - 1) + Fib(n - 2);
end proc:

CodeTools:-Profiling:-Profile(Fib):
result := Fib(30):
CodeTools:-Profiling:-PrintProfiles(Fib):
CodeTools:-Profiling:-UnProfile(Fib):
print(result); # 832040
