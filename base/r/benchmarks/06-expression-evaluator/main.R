raise_eval_error <- function(code) {
  err <- structure(
    list(message = code, code = code),
    class = c("eval_error", "error", "condition")
  )
  stop(err)
}

is_ident <- function(tok) {
  grepl("^[A-Za-z_][A-Za-z0-9_]*$", tok)
}

is_number_token <- function(tok) {
  grepl("^-?[0-9]+(?:\\.[0-9]+)?$", tok)
}

tokenize_sexp <- function(line) {
  padded <- trimws(gsub("([()])", " \\1 ", line))
  if (!nzchar(padded)) {
    return(character(0))
  }
  strsplit(padded, "[[:space:]]+")[[1L]]
}

parse_sexp_line <- function(line) {
  tokens <- tokenize_sexp(line)
  total <- length(tokens)
  state <- new.env(parent = emptyenv())
  state$pos <- 1L

  parse_expr <- function() {
    if (state$pos > total) {
      raise_eval_error("syntax_error")
    }
    tok <- tokens[state$pos]
    state$pos <- state$pos + 1L
    if (tok == ")") {
      raise_eval_error("syntax_error")
    }
    if (tok != "(") {
      if (is_number_token(tok)) {
        return(list(kind = "num", value = as.numeric(tok)))
      }
      if (is_ident(tok)) {
        return(list(kind = "var", name = tok))
      }
      raise_eval_error("syntax_error")
    }

    if (state$pos > total || tokens[state$pos] == ")") {
      raise_eval_error("syntax_error")
    }
    head <- tokens[state$pos]
    state$pos <- state$pos + 1L

    if (head == "let") {
      if (state$pos > total) {
        raise_eval_error("syntax_error")
      }
      name <- tokens[state$pos]
      state$pos <- state$pos + 1L
      if (!is_ident(name)) {
        raise_eval_error("syntax_error")
      }
      val_expr <- parse_expr()
      body_expr <- parse_expr()
      if (state$pos > total || tokens[state$pos] != ")") {
        raise_eval_error("syntax_error")
      }
      state$pos <- state$pos + 1L
      return(list(kind = "let", name = name, value = val_expr, body = body_expr))
    }

    if (head == "call") {
      if (state$pos > total) {
        raise_eval_error("syntax_error")
      }
      name <- tokens[state$pos]
      state$pos <- state$pos + 1L
      if (!is_ident(name)) {
        raise_eval_error("syntax_error")
      }
      args <- list()
      while (state$pos <= total && tokens[state$pos] != ")") {
        args[[length(args) + 1L]] <- parse_expr()
      }
      if (state$pos > total || tokens[state$pos] != ")") {
        raise_eval_error("syntax_error")
      }
      state$pos <- state$pos + 1L
      return(list(kind = "call", name = name, args = args))
    }

    if (head %in% c("neg", "+", "-", "*", "/")) {
      args <- list()
      while (state$pos <= total && tokens[state$pos] != ")") {
        args[[length(args) + 1L]] <- parse_expr()
      }
      if (state$pos > total || tokens[state$pos] != ")") {
        raise_eval_error("syntax_error")
      }
      state$pos <- state$pos + 1L
      if (head == "neg") {
        if (length(args) != 1L) {
          raise_eval_error("arity_mismatch")
        }
        return(list(kind = "neg", expr = args[[1L]]))
      }
      if (length(args) != 2L) {
        raise_eval_error("arity_mismatch")
      }
      return(list(kind = "bin", op = head, left = args[[1L]], right = args[[2L]]))
    }

    raise_eval_error("syntax_error")
  }

  expr <- parse_expr()
  if (state$pos <= total) {
    raise_eval_error("syntax_error")
  }
  expr
}

BUILTIN_ARITIES <- c(abs = 1L, min = 2L, max = 2L, pow = 2L, clamp = 3L)

eval_expr <- function(expr, env) {
  kind <- expr$kind
  if (kind == "num") {
    return(expr$value)
  }
  if (kind == "var") {
    val <- get0(expr$name, envir = env, inherits = TRUE, ifnotfound = NULL)
    if (is.null(val)) {
      raise_eval_error("unbound_variable")
    }
    return(val)
  }
  if (kind == "neg") {
    return(-eval_expr(expr$expr, env))
  }
  if (kind == "bin") {
    left <- eval_expr(expr$left, env)
    right <- eval_expr(expr$right, env)
    op <- expr$op
    out <- if (op == "+") {
      left + right
    } else if (op == "-") {
      left - right
    } else if (op == "*") {
      left * right
    } else {
      if (right == 0.0) {
        raise_eval_error("division_by_zero")
      }
      left / right
    }
    if (!is.finite(out)) {
      raise_eval_error("division_by_zero")
    }
    return(out)
  }
  if (kind == "let") {
    val <- eval_expr(expr$value, env)
    child <- new.env(parent = env)
    child[[expr$name]] <- val
    return(eval_expr(expr$body, child))
  }
  if (kind == "call") {
    fn_name <- expr$name
    if (!(fn_name %in% names(BUILTIN_ARITIES))) {
      raise_eval_error("unknown_function")
    }
    expected_arity <- BUILTIN_ARITIES[[fn_name]]
    if (length(expr$args) != expected_arity) {
      raise_eval_error("arity_mismatch")
    }
    vals <- vapply(expr$args, function(arg) eval_expr(arg, env), numeric(1L))
    out <- if (fn_name == "abs") {
      abs(vals[1L])
    } else if (fn_name == "min") {
      min(vals[1L], vals[2L])
    } else if (fn_name == "max") {
      max(vals[1L], vals[2L])
    } else if (fn_name == "pow") {
      suppressWarnings(vals[1L] ^ vals[2L])
    } else {
      min(max(vals[1L], vals[2L]), vals[3L])
    }
    if (!is.finite(out)) {
      raise_eval_error("division_by_zero")
    }
    return(out)
  }
  raise_eval_error("syntax_error")
}

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) < 1L) {
    stop("Usage: main.R <input_file>")
  }

  raw_lines <- readLines(args[1L], warn = FALSE, encoding = "UTF-8")
  root_env <- emptyenv()
  output <- character(0)

  for (raw in raw_lines) {
    line <- trimws(raw)
    if (!nzchar(line) || startsWith(line, "#")) {
      next
    }
    result <- tryCatch(
      {
        val <- eval_expr(parse_sexp_line(line), root_env)
        normalized <- if (abs(val) < 1e-12) 0.0 else val
        sprintf("ok %.6f", normalized)
      },
      eval_error = function(e) sprintf("error %s", e$code),
      error = function(e) "error syntax_error"
    )
    output <- c(output, result)
  }

  if (length(output) > 0L) {
    cat(paste(output, collapse = "\n"), "\n", sep = "")
  }
}

main()
