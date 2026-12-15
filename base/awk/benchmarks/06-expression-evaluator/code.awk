function is_ident(tok) {
    return (tok ~ /^[A-Za-z_][A-Za-z0-9_]*$/)
}

function is_num_tok(tok) {
    return (tok ~ /^-?[0-9]+(\.[0-9]+)?$/)
}

function tokenize_sexp(line,    padded) {
    padded = line
    gsub(/\(/, " ( ", padded)
    gsub(/\)/, " ) ", padded)
    SEXP_LEN = split(padded, SEXP_TOK)
    SEXP_POS = 1
}

function eval_node(env_depth,    tok, head, name, val, arg_count, args, i, lhs, rhs, res, had_prev, prev_val, expected_arity) {
    if (SEXP_ERR != "") return 0
    if (SEXP_POS > SEXP_LEN) {
        SEXP_ERR = "syntax_error"
        return 0
    }
    tok = SEXP_TOK[SEXP_POS++]
    if (tok == ")") {
        SEXP_ERR = "syntax_error"
        return 0
    }
    if (tok != "(") {
        if (is_num_tok(tok)) {
            return tok + 0
        }
        if (is_ident(tok)) {
            if (tok in SEXP_ENV) {
                return SEXP_ENV[tok]
            }
            SEXP_ERR = "unbound_variable"
            return 0
        }
        SEXP_ERR = "syntax_error"
        return 0
    }

    if (SEXP_POS > SEXP_LEN) {
        SEXP_ERR = "syntax_error"
        return 0
    }
    head = SEXP_TOK[SEXP_POS++]
    if (head == ")") {
        SEXP_ERR = "syntax_error"
        return 0
    }

    if (head == "let") {
        if (SEXP_POS > SEXP_LEN) {
            SEXP_ERR = "syntax_error"
            return 0
        }
        name = SEXP_TOK[SEXP_POS++]
        if (!is_ident(name)) {
            SEXP_ERR = "syntax_error"
            return 0
        }
        val = eval_node(env_depth + 1)
        if (SEXP_ERR != "") return 0
        had_prev = (name in SEXP_ENV)
        if (had_prev) prev_val = SEXP_ENV[name]
        SEXP_ENV[name] = val
        res = eval_node(env_depth + 1)
        if (had_prev) {
            SEXP_ENV[name] = prev_val
        } else {
            delete SEXP_ENV[name]
        }
        if (SEXP_ERR != "") return 0
        if (SEXP_POS > SEXP_LEN || SEXP_TOK[SEXP_POS] != ")") {
            SEXP_ERR = "syntax_error"
            return 0
        }
        SEXP_POS++
        return res
    }

    if (head == "call") {
        if (SEXP_POS > SEXP_LEN) {
            SEXP_ERR = "syntax_error"
            return 0
        }
        name = SEXP_TOK[SEXP_POS++]
        if (!is_ident(name)) {
            SEXP_ERR = "syntax_error"
            return 0
        }
        arg_count = 0
        while (SEXP_POS <= SEXP_LEN && SEXP_TOK[SEXP_POS] != ")") {
            arg_count++
            args[arg_count] = eval_node(env_depth + 1)
            if (SEXP_ERR != "") return 0
        }
        if (SEXP_POS > SEXP_LEN) {
            SEXP_ERR = "syntax_error"
            return 0
        }
        SEXP_POS++

        if (name == "abs") expected_arity = 1
        else if (name == "min" || name == "max" || name == "pow") expected_arity = 2
        else if (name == "clamp") expected_arity = 3
        else {
            SEXP_ERR = "unknown_function"
            return 0
        }
        if (arg_count != expected_arity) {
            SEXP_ERR = "arity_mismatch"
            return 0
        }

        if (name == "abs") {
            res = args[1] < 0 ? -args[1] : args[1]
        } else if (name == "min") {
            res = args[1] < args[2] ? args[1] : args[2]
        } else if (name == "max") {
            res = args[1] > args[2] ? args[1] : args[2]
        } else if (name == "pow") {
            if (args[1] < 0 && args[2] != int(args[2])) {
                SEXP_ERR = "division_by_zero"
                return 0
            }
            if (args[1] == 0 && args[2] < 0) {
                SEXP_ERR = "division_by_zero"
                return 0
            }
            res = args[1] ^ args[2]
        } else if (name == "clamp") {
            res = args[1]
            if (res < args[2]) res = args[2]
            if (res > args[3]) res = args[3]
        }
        if (res != res || res == 1e309 || res == -1e309) {
            SEXP_ERR = "division_by_zero"
            return 0
        }
        return res
    }

    if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
        arg_count = 0
        while (SEXP_POS <= SEXP_LEN && SEXP_TOK[SEXP_POS] != ")") {
            arg_count++
            args[arg_count] = eval_node(env_depth + 1)
            if (SEXP_ERR != "") return 0
        }
        if (SEXP_POS > SEXP_LEN) {
            SEXP_ERR = "syntax_error"
            return 0
        }
        SEXP_POS++

        if (head == "neg") {
            if (arg_count != 1) {
                SEXP_ERR = "arity_mismatch"
                return 0
            }
            return -args[1]
        }
        if (arg_count != 2) {
            SEXP_ERR = "arity_mismatch"
            return 0
        }
        lhs = args[1]
        rhs = args[2]
        if (head == "+") res = lhs + rhs
        else if (head == "-") res = lhs - rhs
        else if (head == "*") res = lhs * rhs
        else {
            if (rhs == 0) {
                SEXP_ERR = "division_by_zero"
                return 0
            }
            res = lhs / rhs
        }
        if (res != res || res == 1e309 || res == -1e309) {
            SEXP_ERR = "division_by_zero"
            return 0
        }
        return res
    }

    SEXP_ERR = "syntax_error"
    return 0
}

function eval_expressions_file(file_path,    raw_line, trimmed, val, out, first) {
    out = ""
    first = 1
    while ((getline raw_line < file_path) > 0) {
        trimmed = raw_line
        sub(/^[ \t\r\n]+/, "", trimmed)
        sub(/[ \t\r\n]+$/, "", trimmed)
        if (trimmed == "" || substr(trimmed, 1, 1) == "#") {
            continue
        }
        delete SEXP_ENV
        SEXP_ERR = ""
        tokenize_sexp(trimmed)
        val = eval_node(0)
        if (SEXP_ERR == "" && SEXP_POS <= SEXP_LEN) {
            SEXP_ERR = "syntax_error"
        }
        if (!first) out = out "\n"
        first = 0
        if (SEXP_ERR != "") {
            out = out "error " SEXP_ERR
        } else {
            if (val > -1e-12 && val < 1e-12) val = 0.0
            out = out sprintf("ok %.6f", val)
        }
    }
    close(file_path)
    return out
}
