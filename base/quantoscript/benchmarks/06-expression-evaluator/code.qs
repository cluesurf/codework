# 06-expression-evaluator in QuantoScript (1-based indexing + try/oops)

func is_digit_code(code) {
    return code >= 48 && code <= 57
}

func is_ident_start_code(code) {
    return (code >= 65 && code <= 90) || (code >= 97 && code <= 122) || code == 95
}

func is_valid_identifier(token) {
    length = len(token)
    if length == 0 {
        return false
    }
    if !is_ident_start_code(ord(token[1])) {
        return false
    }
    index = 2
    while index <= length {
        code = ord(token[index])
        if !is_ident_start_code(code) && !is_digit_code(code) {
            return false
        }
        index = index + 1
    }
    return true
}

func is_valid_number(token) {
    length = len(token)
    if length == 0 {
        return false
    }
    index = 1
    if token[1] == "-" {
        index = 2
        if index > length {
            return false
        }
    }
    seen_digit = false
    seen_dot = false
    while index <= length {
        ch = token[index]
        if is_digit_code(ord(ch)) {
            seen_digit = true
        } maybe ch == "." && !seen_dot && seen_digit {
            seen_dot = true
            if index + 1 > length || !is_digit_code(ord(token[index + 1])) {
                return false
            }
        } else {
            return false
        }
        index = index + 1
    }
    return seen_digit
}

func tokenize(line) {
    tokens = []
    current = ""
    index = 1
    length = len(line)
    while index <= length {
        ch = line[index]
        if ch == "(" || ch == ")" {
            if len(current) > 0 {
                tokens.append(current)
                current = ""
            }
            tokens.append(ch)
        } maybe ch == " " || ch == "\t" || ch == "\r" || ch == "\n" {
            if len(current) > 0 {
                tokens.append(current)
                current = ""
            }
        } else {
            current = current + ch
        }
        index = index + 1
    }
    if len(current) > 0 {
        tokens.append(current)
    }
    return tokens
}

func ensure_finite(value) {
    if value != value || value == 1.0 / 0.0 || value == -1.0 / 0.0 {
        oops("division_by_zero")
    }
    return value
}

func lookup_binding(names, values, target) {
    index = len(names)
    while index >= 1 {
        if names[index] == target {
            return values[index]
        }
        index = index - 1
    }
    oops("unbound_variable")
}

func clone_list(items) {
    copy = []
    index = 1
    while index <= len(items) {
        copy.append(items[index])
        index = index + 1
    }
    return copy
}

func evaluate_form(tokens, start_index, names, values) {
    if start_index > len(tokens) {
        oops("syntax_error")
    }
    token = tokens[start_index]
    cursor = start_index + 1

    if token == ")" {
        oops("syntax_error")
    }

    if token != "(" {
        if is_valid_number(token) {
            return [ensure_finite(float(token)), cursor]
        }
        if is_valid_identifier(token) {
            return [lookup_binding(names, values, token), cursor]
        }
        oops("syntax_error")
    }

    if cursor > len(tokens) || tokens[cursor] == ")" {
        oops("syntax_error")
    }

    head = tokens[cursor]
    cursor = cursor + 1

    if head == "let" {
        if cursor > len(tokens) || !is_valid_identifier(tokens[cursor]) {
            oops("syntax_error")
        }
        ident = tokens[cursor]
        cursor = cursor + 1
        val_step = evaluate_form(tokens, cursor, names, values)
        next_names = clone_list(names)
        next_values = clone_list(values)
        next_names.append(ident)
        next_values.append(val_step[1])
        body_step = evaluate_form(tokens, val_step[2], next_names, next_values)
        end_cursor = body_step[2]
        if end_cursor > len(tokens) || tokens[end_cursor] != ")" {
            oops("syntax_error")
        }
        return [ensure_finite(body_step[1]), end_cursor + 1]
    }

    if head == "call" {
        if cursor > len(tokens) || !is_valid_identifier(tokens[cursor]) {
            oops("syntax_error")
        }
        fn_name = tokens[cursor]
        cursor = cursor + 1
        arguments = []
        while cursor <= len(tokens) && tokens[cursor] != ")" {
            arg_step = evaluate_form(tokens, cursor, names, values)
            arguments.append(arg_step[1])
            cursor = arg_step[2]
        }
        if cursor > len(tokens) || tokens[cursor] != ")" {
            oops("syntax_error")
        }
        cursor = cursor + 1

        if fn_name == "abs" {
            if len(arguments) != 1 {
                oops("arity_mismatch")
            }
            val = arguments[1]
            if val < 0.0 {
                val = -val
            }
            return [ensure_finite(val), cursor]
        } maybe fn_name == "min" {
            if len(arguments) != 2 {
                oops("arity_mismatch")
            }
            if arguments[1] < arguments[2] {
                return [ensure_finite(arguments[1]), cursor]
            }
            return [ensure_finite(arguments[2]), cursor]
        } maybe fn_name == "max" {
            if len(arguments) != 2 {
                oops("arity_mismatch")
            }
            if arguments[1] > arguments[2] {
                return [ensure_finite(arguments[1]), cursor]
            }
            return [ensure_finite(arguments[2]), cursor]
        } maybe fn_name == "pow" {
            if len(arguments) != 2 {
                oops("arity_mismatch")
            }
            return [ensure_finite(pow(arguments[1], arguments[2])), cursor]
        } maybe fn_name == "clamp" {
            if len(arguments) != 3 {
                oops("arity_mismatch")
            }
            raised = arguments[1]
            if raised < arguments[2] {
                raised = arguments[2]
            }
            if raised > arguments[3] {
                raised = arguments[3]
            }
            return [ensure_finite(raised), cursor]
        } else {
            oops("unknown_function")
        }
    }

    if head != "neg" && head != "+" && head != "-" && head != "*" && head != "/" {
        oops("syntax_error")
    }

    operands = []
    while cursor <= len(tokens) && tokens[cursor] != ")" {
        op_step = evaluate_form(tokens, cursor, names, values)
        operands.append(op_step[1])
        cursor = op_step[2]
    }
    if cursor > len(tokens) || tokens[cursor] != ")" {
        oops("syntax_error")
    }
    cursor = cursor + 1

    if head == "neg" {
        if len(operands) != 1 {
            oops("arity_mismatch")
        }
        return [ensure_finite(-operands[1]), cursor]
    }

    if len(operands) != 2 {
        oops("arity_mismatch")
    }

    if head == "+" {
        return [ensure_finite(operands[1] + operands[2]), cursor]
    } maybe head == "-" {
        return [ensure_finite(operands[1] - operands[2]), cursor]
    } maybe head == "*" {
        return [ensure_finite(operands[1] * operands[2]), cursor]
    } else {
        if operands[2] == 0.0 {
            oops("division_by_zero")
        }
        return [ensure_finite(operands[1] / operands[2]), cursor]
    }
}

func format_fixed6(value) {
    clean = value
    if clean == 0.0 {
        clean = 0.0
    }
    negative = clean < 0.0
    if negative {
        clean = -clean
    }
    scaled = floor(clean * 1000000.0 + 0.5)
    whole = floor(scaled / 1000000)
    fraction = scaled - whole * 1000000
    fraction_text = str(int(fraction))
    while len(fraction_text) < 6 {
        fraction_text = "0" + fraction_text
    }
    prefix = ""
    if negative && scaled > 0 {
        prefix = "-"
    }
    return prefix + str(int(whole)) + "." + fraction_text
}

func evaluate_line(line) {
    tokens = tokenize(line)
    if len(tokens) == 0 {
        return "error syntax_error"
    }
    try {
        step = evaluate_form(tokens, 1, [], [])
        if step[2] != len(tokens) + 1 {
            return "error syntax_error"
        }
        return "ok " + format_fixed6(step[1])
    } oops err {
        return "error " + err
    }
}
