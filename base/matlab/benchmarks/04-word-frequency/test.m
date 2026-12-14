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

    input_path = positional{1};
    top_n = 10;
    if numel(positional) > 1
        top_n = str2double(positional{2});
    end

    fid = fopen(input_path, 'rb');
    raw_bytes = fread(fid, Inf, '*uint8');
    fclose(fid);

    lines = {};
    for k = 1:iterations
        lines = code.count_words(raw_bytes, top_n);
    end
    for idx = 1:numel(lines)
        fprintf('%s\n', lines{idx});
    end
end
