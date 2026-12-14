classdef code
    methods (Static)
        function [n, left_mat, right_mat] = parse_matrices(values)
            n = values(1);
            count = n * n;
            left_mat = reshape(values(2:(1 + count)), [n, n]).';
            right_mat = reshape(values((2 + count):(1 + 2 * count)), [n, n]).';
        end

        function lines = multiply_matrices(n, left_mat, right_mat)
            product = left_mat * right_mat;
            tr = trace(product);
            total_sum = sum(product(:));
            mid = floor(n / 2) + 1;
            c00 = product(1, 1);
            cmid = product(mid, mid);
            clast = product(n, n);

            lines = {
                sprintf('size %d', n),
                sprintf('trace %.6f', tr),
                sprintf('sum %.6f', total_sum),
                sprintf('corners %.6f %.6f %.6f', c00, cmid, clast)
            };
        end
    end
end
