function test(varargin)
    positional = {};
    iterations = 1;
    i = 1;
    while i <= numel(varargin)
        if strcmp(varargin{i}, '--iterations') && i + 1 <= numel(varargin)
            iterations = max(1, str2double(varargin{i + 1}));
            i = i + 2;
        else
            positional{end + 1} = varargin{i}; %#ok<AGROW>
            i = i + 1;
        end
    end

    limit = 1000000;
    if ~isempty(positional)
        limit = str2double(positional{1});
    end

    count = uint64(0);
    last_prime = uint64(0);
    total = uint64(0);
    for k = 1:iterations
        [count, last_prime, total] = code.sieve_primes(limit);
    end
    fprintf('%llu %llu %llu\n', count, last_prime, total);
end
