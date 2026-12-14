% Built-in profiler records call counts and execution hotspots without external tools
profile on;
value = fib(30);
profile off;

stats = profile("info");
assert(value == 832040);
assert(~isempty(stats.FunctionTable));

function out = fib(n)
    if n <= 1
        out = n;
    else
        out = fib(n - 1) + fib(n - 2);
    end
end
