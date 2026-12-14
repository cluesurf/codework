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

    max_depth = 14;
    if ~isempty(positional)
        max_depth = str2double(positional{1});
    end

    lines = {};
    for k = 1:iterations
        lines = code.run_binary_trees(max_depth);
    end
    for idx = 1:numel(lines)
        fprintf('%s\n', lines{idx});
    end
end
