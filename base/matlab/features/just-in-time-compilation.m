% MATLAB LXE JIT-compiles hot numeric loops to native machine code during execution
warmup = sum_step(1000);
assert(warmup == 500500);

tic;
total = sum_step(100000);
elapsedSeconds = toc;

assert(total == 5000050000);
assert(elapsedSeconds >= 0);

function total = sum_step(n)
    total = 0;
    for k = 1:n
        total = total + k;
    end
end
