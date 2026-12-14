classdef code
    methods (Static)
        function [in_w, in_h, offset] = parse_p6_header(raw)
            len = numel(raw);
            i = 1;
            tokens = {};
            while numel(tokens) < 4 && i <= len
                while i <= len && any(raw(i) == [32, 9, 10, 13])
                    i = i + 1;
                end
                if i <= len && raw(i) == 35
                    while i <= len && raw(i) ~= 10
                        i = i + 1;
                    end
                    continue;
                end
                start_idx = i;
                while i <= len && ~any(raw(i) == [32, 9, 10, 13, 35])
                    i = i + 1;
                end
                if i > start_idx
                    tokens{end + 1} = char(raw(start_idx:(i - 1)).'); %#ok<AGROW>
                end
            end
            if numel(tokens) < 4 || ~strcmp(tokens{1}, 'P6') || str2double(tokens{4}) ~= 255
                error('Expected binary P6 PPM with maxval 255');
            end
            in_w = str2double(tokens{2});
            in_h = str2double(tokens{3});
            offset = i + 1;
        end

        function [pgm_bytes, min_b, max_b, mean_val, pixel_sum] = process_image(raw, out_w, out_h)
            [in_w, in_h, offset] = code.parse_p6_header(raw);
            in_pixels = in_w * in_h;
            rgb = double(reshape(raw(offset:(offset + in_pixels * 3 - 1)), [3, in_w, in_h]));
            gray = squeeze(0.299 * rgb(1, :, :) + 0.587 * rgb(2, :, :) + 0.114 * rgb(3, :, :)).';

            if out_w > 1
                sx = (0:(out_w - 1)) * (in_w - 1) / (out_w - 1);
            else
                sx = zeros(1, out_w);
            end
            if out_h > 1
                sy = (0:(out_h - 1)).' * (in_h - 1) / (out_h - 1);
            else
                sy = zeros(out_h, 1);
            end

            x0 = floor(sx) + 1;
            x1 = min(x0 + 1, in_w);
            fx = sx - (x0 - 1);
            y0 = floor(sy) + 1;
            y1 = min(y0 + 1, in_h);
            fy = sy - (y0 - 1);

            resized = ((1 - fy) * (1 - fx)) .* gray(y0, x0) + ...
                      ((1 - fy) * fx) .* gray(y0, x1) + ...
                      (fy * (1 - fx)) .* gray(y1, x0) + ...
                      (fy * fx) .* gray(y1, x1);

            weights = [1, 4, 6, 4, 1];
            blurred = zeros(out_h, out_w);
            for ky = -2:2
                sy_idx = min(max((1:out_h) + ky, 1), out_h);
                wy = weights(ky + 3);
                for kx = -2:2
                    sx_idx = min(max((1:out_w) + kx, 1), out_w);
                    blurred = blurred + resized(sy_idx, sx_idx) * (wy * weights(kx + 3));
                end
            end
            blurred = blurred / 256.0;

            ym1 = min(max((1:out_h) - 1, 1), out_h);
            yp1 = min(max((1:out_h) + 1, 1), out_h);
            xm1 = min(max((1:out_w) - 1, 1), out_w);
            xp1 = min(max((1:out_w) + 1, 1), out_w);

            tl = blurred(ym1, xm1);
            tc = blurred(ym1, :);
            tr = blurred(ym1, xp1);
            ml = blurred(:, xm1);
            mr = blurred(:, xp1);
            bl = blurred(yp1, xm1);
            bc = blurred(yp1, :);
            br = blurred(yp1, xp1);

            gx = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br;
            gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br;
            edges = sqrt(gx .* gx + gy .* gy);

            min_v = min(edges(:));
            max_v = max(edges(:));
            span = max_v - min_v;
            if span < 1e-12
                pixels = zeros(out_h, out_w, 'uint8');
            else
                scaled = floor((edges - min_v) * (255.0 / span) + 0.5);
                pixels = uint8(min(max(scaled, 0), 255));
            end

            flat_pixels = reshape(pixels.', [], 1);
            header = uint8(sprintf('P5\n%d %d\n255\n', out_w, out_h).');
            pgm_bytes = [header; flat_pixels];

            min_b = double(min(flat_pixels));
            max_b = double(max(flat_pixels));
            pixel_sum = sum(double(flat_pixels));
            mean_val = pixel_sum / (out_w * out_h);
        end
    end
end
