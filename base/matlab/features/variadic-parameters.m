% varargin collects any number of trailing positional arguments into a cell array
assert(sumAll(1, 2, 3, 4) == 10);
assert(sumAll() == 0);

function total = sumAll(varargin)
    total = 0;
    for k = 1:nargin
        total = total + varargin{k};
    end
end
