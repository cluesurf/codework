function test(varargin)
    iterations = 1;
    i = 1;
    while i <= numel(varargin)
        if strcmp(varargin{i}, '--iterations') && i + 1 <= numel(varargin)
            iterations = max(1, str2double(varargin{i + 1}));
            i = i + 2;
        else
            i = i + 1;
        end
    end

    message = '';
    for k = 1:iterations
        message = code.greet();
    end
    fprintf('%s\n', message);
end
