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
    output_path = positional{2};
    out_w = str2double(positional{3});
    out_h = str2double(positional{4});

    fid = fopen(input_path, 'rb');
    raw = fread(fid, Inf, '*uint8');
    fclose(fid);

    pgm_bytes = uint8([]);
    min_b = 0;
    max_b = 0;
    mean_val = 0.0;
    pixel_sum = 0;
    for k = 1:iterations
        [pgm_bytes, min_b, max_b, mean_val, pixel_sum] = code.process_image(raw, out_w, out_h);
    end

    out_fid = fopen(output_path, 'wb');
    fwrite(out_fid, pgm_bytes, 'uint8');
    fclose(out_fid);

    fprintf('dimensions %dx%d min %d max %d mean %.4f sum %.0f\n', out_w, out_h, min_b, max_b, mean_val, pixel_sum);
end
