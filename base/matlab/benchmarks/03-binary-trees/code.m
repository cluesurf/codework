classdef code
    methods (Static)
        function node = make_tree(depth)
            if depth <= 0
                node = struct('left', [], 'right', []);
            else
                node = struct('left', code.make_tree(depth - 1), 'right', code.make_tree(depth - 1));
            end
        end

        function total = check_tree(node)
            if isempty(node.left)
                total = 1;
            else
                total = 1 + code.check_tree(node.left) + code.check_tree(node.right);
            end
        end

        function lines = run_binary_trees(max_depth)
            min_depth = 4;
            effective_max = max(min_depth + 2, max_depth);
            stretch_depth = effective_max + 1;
            lines = {};

            stretch = code.make_tree(stretch_depth);
            lines{end + 1} = sprintf('stretch tree of depth %d\t check: %d', stretch_depth, code.check_tree(stretch));
            clear stretch;

            long_lived = code.make_tree(effective_max);
            for depth = min_depth:2:effective_max
                count = bitshift(1, effective_max - depth + min_depth);
                total = 0;
                for i = 1:count
                    total = total + code.check_tree(code.make_tree(depth));
                end
                lines{end + 1} = sprintf('%d\t trees of depth %d\t check: %d', count, depth, total);
            end

            lines{end + 1} = sprintf('long lived tree of depth %d\t check: %d', effective_max, code.check_tree(long_lived));
        end
    end
end
