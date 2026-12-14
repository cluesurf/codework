classdef code
    methods (Static)
        function lines = count_words(raw_bytes, top_n)
            upper_mask = (raw_bytes >= 65) & (raw_bytes <= 90);
            raw_bytes(upper_mask) = raw_bytes(upper_mask) + 32;
            alpha_mask = (raw_bytes >= 97) & (raw_bytes <= 122);

            padded = [false, alpha_mask(:).', false];
            edges = diff(int8(padded));
            starts = find(edges == 1);
            ends = find(edges == -1) - 1;
            total_words = numel(starts);

            if total_words == 0
                lines = {'total 0 unique 0'};
                return;
            end

            words = cell(total_words, 1);
            for i = 1:total_words
                words{i} = char(raw_bytes(starts(i):ends(i)).');
            end

            [unique_words, ~, idx] = unique(words);
            counts = accumarray(idx, 1);
            [unique_words, lex_order] = sort(unique_words);
            counts = counts(lex_order);
            [~, count_order] = sort(counts, 'descend');
            unique_words = unique_words(count_order);
            counts = counts(count_order);

            limit = min(max(0, top_n), numel(unique_words));
            lines = cell(limit + 1, 1);
            for i = 1:limit
                lines{i} = sprintf('%s %d', unique_words{i}, counts(i));
            end
            lines{limit + 1} = sprintf('total %d unique %d', total_words, numel(unique_words));
        end
    end
end
