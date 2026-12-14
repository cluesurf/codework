classdef code
    methods (Static)
        function ok = is_ident(tok)
            ok = ~isempty(regexp(tok, '^[A-Za-z_][A-Za-z0-9_]*$', 'once'));
        end

        function ok = is_number_token(tok)
            ok = ~isempty(regexp(tok, '^-?[0-9]+(\.[0-9]+)?$', 'once'));
        end

        function tokens = tokenize(line)
            tokens = {};
            i = 1;
            n = numel(line);
            while i <= n
                ch = line(i);
                if ch == ' ' || ch == char(9) || ch == char(13) || ch == char(10)
                    i = i + 1;
                elseif ch == '(' || ch == ')'
                    tokens{end + 1} = ch; %#ok<AGROW>
                    i = i + 1;
                else
                    start_idx = i;
                    while i <= n
                        c = line(i);
                        if c == ' ' || c == char(9) || c == char(13) || c == char(10) || c == '(' || c == ')'
                            break;
                        end
                        i = i + 1;
                    end
                    tokens{end + 1} = line(start_idx:(i - 1)); %#ok<AGROW>
                end
            end
        end

        function [node, pos, err] = parse_expr(tokens, pos)
            node = struct();
            err = '';
            if pos > numel(tokens)
                err = 'syntax_error';
                return;
            end
            tok = tokens{pos};
            pos = pos + 1;
            if strcmp(tok, ')')
                err = 'syntax_error';
                return;
            end
            if ~strcmp(tok, '(')
                if code.is_number_token(tok)
                    node = struct('kind', 'num', 'val', str2double(tok));
                    return;
                end
                if code.is_ident(tok)
                    node = struct('kind', 'var', 'name', tok);
                    return;
                end
                err = 'syntax_error';
                return;
            end

            if pos > numel(tokens) || strcmp(tokens{pos}, ')')
                err = 'syntax_error';
                return;
            end
            head = tokens{pos};
            pos = pos + 1;

            if strcmp(head, 'let')
                if pos > numel(tokens)
                    err = 'syntax_error';
                    return;
                end
                ident = tokens{pos};
                pos = pos + 1;
                if ~code.is_ident(ident)
                    err = 'syntax_error';
                    return;
                end
                [val_expr, pos, err] = code.parse_expr(tokens, pos);
                if ~isempty(err), return; end
                [body_expr, pos, err] = code.parse_expr(tokens, pos);
                if ~isempty(err), return; end
                if pos > numel(tokens) || ~strcmp(tokens{pos}, ')')
                    err = 'syntax_error';
                    return;
                end
                pos = pos + 1;
                node = struct('kind', 'let', 'name', ident, 'value', val_expr, 'body', body_expr);
                return;
            end

            if strcmp(head, 'call')
                if pos > numel(tokens)
                    err = 'syntax_error';
                    return;
                end
                fn_name = tokens{pos};
                pos = pos + 1;
                if ~code.is_ident(fn_name)
                    err = 'syntax_error';
                    return;
                end
                args = {};
                while pos <= numel(tokens) && ~strcmp(tokens{pos}, ')')
                    [arg_expr, pos, err] = code.parse_expr(tokens, pos);
                    if ~isempty(err), return; end
                    args{end + 1} = arg_expr; %#ok<AGROW>
                end
                if pos > numel(tokens) || ~strcmp(tokens{pos}, ')')
                    err = 'syntax_error';
                    return;
                end
                pos = pos + 1;
                node = struct('kind', 'call', 'name', fn_name, 'args', {args});
                return;
            end

            if any(strcmp(head, {'neg', '+', '-', '*', '/'}))
                args = {};
                while pos <= numel(tokens) && ~strcmp(tokens{pos}, ')')
                    [arg_expr, pos, err] = code.parse_expr(tokens, pos);
                    if ~isempty(err), return; end
                    args{end + 1} = arg_expr; %#ok<AGROW>
                end
                if pos > numel(tokens) || ~strcmp(tokens{pos}, ')')
                    err = 'syntax_error';
                    return;
                end
                pos = pos + 1;
                if strcmp(head, 'neg')
                    if numel(args) ~= 1
                        err = 'arity_mismatch';
                        return;
                    end
                    node = struct('kind', 'neg', 'inner', args{1});
                    return;
                end
                if numel(args) ~= 2
                    err = 'arity_mismatch';
                    return;
                end
                node = struct('kind', 'bin', 'op', head, 'left', args{1}, 'right', args{2});
                return;
            end

            err = 'syntax_error';
        end

        function [val, err] = eval_node(node, env_names, env_vals)
            val = 0.0;
            err = '';
            switch node.kind
                case 'num'
                    val = node.val;
                case 'var'
                    idx = find(strcmp(env_names, node.name), 1, 'last');
                    if isempty(idx)
                        err = 'unbound_variable';
                        return;
                    end
                    val = env_vals(idx);
                case 'neg'
                    [inner_val, err] = code.eval_node(node.inner, env_names, env_vals);
                    if ~isempty(err), return; end
                    val = -inner_val;
                case 'bin'
                    [lhs, err] = code.eval_node(node.left, env_names, env_vals);
                    if ~isempty(err), return; end
                    [rhs, err] = code.eval_node(node.right, env_names, env_vals);
                    if ~isempty(err), return; end
                    switch node.op
                        case '+'
                            val = lhs + rhs;
                        case '-'
                            val = lhs - rhs;
                        case '*'
                            val = lhs * rhs;
                        case '/'
                            if rhs == 0.0
                                err = 'division_by_zero';
                                return;
                            end
                            val = lhs / rhs;
                    end
                    if ~isfinite(val)
                        err = 'division_by_zero';
                        return;
                    end
                case 'let'
                    [bound, err] = code.eval_node(node.value, env_names, env_vals);
                    if ~isempty(err), return; end
                    next_names = [env_names, {node.name}];
                    next_vals = [env_vals, bound];
                    [val, err] = code.eval_node(node.body, next_names, next_vals);
                case 'call'
                    switch node.name
                        case 'abs'
                            expected = 1;
                        case {'min', 'max', 'pow'}
                            expected = 2;
                        case 'clamp'
                            expected = 3;
                        otherwise
                            err = 'unknown_function';
                            return;
                    end
                    if numel(node.args) ~= expected
                        err = 'arity_mismatch';
                        return;
                    end
                    vals = zeros(1, expected);
                    for i = 1:expected
                        [vals(i), err] = code.eval_node(node.args{i}, env_names, env_vals);
                        if ~isempty(err), return; end
                    end
                    switch node.name
                        case 'abs'
                            val = abs(vals(1));
                        case 'min'
                            val = min(vals(1), vals(2));
                        case 'max'
                            val = max(vals(1), vals(2));
                        case 'pow'
                            val = vals(1) ^ vals(2);
                            if ~isreal(val)
                                err = 'division_by_zero';
                                return;
                            end
                        case 'clamp'
                            val = min(max(vals(1), vals(2)), vals(3));
                    end
                    if ~isfinite(val)
                        err = 'division_by_zero';
                        return;
                    end
                otherwise
                    err = 'syntax_error';
            end
        end

        function lines = evaluate_lines(content)
            raw_lines = strsplit(content, {'\r\n', '\n'}, 'CollapseDelimiters', false);
            lines = {};
            for i = 1:numel(raw_lines)
                line = strtrim(raw_lines{i});
                if isempty(line) || line(1) == '#'
                    continue;
                end
                tokens = code.tokenize(line);
                [expr, pos, err] = code.parse_expr(tokens, 1);
                if ~isempty(err)
                    lines{end + 1} = ['error ', err]; %#ok<AGROW>
                    continue;
                end
                if pos ~= numel(tokens) + 1
                    lines{end + 1} = 'error syntax_error'; %#ok<AGROW>
                    continue;
                end
                [val, err] = code.eval_node(expr, {}, []);
                if ~isempty(err)
                    lines{end + 1} = ['error ', err]; %#ok<AGROW>
                else
                    if abs(val) < 1e-12
                        val = 0.0;
                    end
                    formatted = sprintf('%.6f', val);
                    if strcmp(formatted, '-0.000000')
                        formatted = '0.000000';
                    end
                    lines{end + 1} = ['ok ', formatted]; %#ok<AGROW>
                end
            end
        end
    end
end
