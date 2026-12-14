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

    fid = fopen(positional{1}, 'r');
    values = fscanf(fid, '%f');
    fclose(fid);
    [n, left_mat, right_mat] = code.parse_matrices(values);

    lines = {};
    for k = 1:iterations
        lines = code.multiply_matrices(n, left_mat, right_mat);
    end
    for idx = 1:numel(lines)
        fprintf('%s\n', lines{idx});
    end
end
