% Parallel Computing Toolbox parfor distributes independent iterations across workers
assert(isequal(parallel_square([1, 2, 3, 4, 5, 6]), [1, 4, 9, 16, 25, 36]));
assert(isempty(parallel_square([])));

function ys = parallel_square(xs)
    n = numel(xs);
    ys = zeros(1, n);
    parfor k = 1:n
        ys(k) = xs(k) ^ 2;
    end
end
