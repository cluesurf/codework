#include <ctype.h>
#include <math.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef enum {
    EXPR_NUM,
    EXPR_VAR,
    EXPR_NEG,
    EXPR_BIN,
    EXPR_LET,
    EXPR_CALL
} ExprKind;

typedef enum {
    OP_ADD,
    OP_SUB,
    OP_MUL,
    OP_DIV
} BinOp;

typedef enum {
    ERR_NONE = 0,
    ERR_SYNTAX,
    ERR_UNBOUND_VAR,
    ERR_UNKNOWN_FN,
    ERR_ARITY,
    ERR_DIV_ZERO
} EvalErr;

static const char *error_tag(EvalErr err) {
    switch (err) {
        case ERR_SYNTAX: return "syntax_error";
        case ERR_UNBOUND_VAR: return "unbound_variable";
        case ERR_UNKNOWN_FN: return "unknown_function";
        case ERR_ARITY: return "arity_mismatch";
        case ERR_DIV_ZERO: return "division_by_zero";
        default: return "syntax_error";
    }
}

typedef struct Expr Expr;
struct Expr {
    ExprKind kind;
    double num;
    char *name;
    BinOp op;
    Expr *left;
    Expr *right;
    Expr **args;
    size_t arg_count;
};

static Expr *alloc_expr(ExprKind kind) {
    Expr *e = (Expr *)calloc(1, sizeof(Expr));
    if (!e) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
    e->kind = kind;
    return e;
}

static void free_expr(Expr *e) {
    if (!e) {
        return;
    }
    free(e->name);
    free_expr(e->left);
    free_expr(e->right);
    for (size_t i = 0; i < e->arg_count; i++) {
        free_expr(e->args[i]);
    }
    free(e->args);
    free(e);
}

typedef struct {
    const char *ptr;
    size_t len;
} Token;

typedef struct {
    Token *items;
    size_t len;
    size_t cap;
} TokenList;

static void token_push(TokenList *list, const char *ptr, size_t len) {
    if (list->len == list->cap) {
        size_t next_cap = list->cap ? list->cap * 2 : 32;
        Token *next = (Token *)realloc(list->items, next_cap * sizeof(Token));
        if (!next) {
            fprintf(stderr, "Allocation failed\n");
            exit(1);
        }
        list->items = next;
        list->cap = next_cap;
    }
    list->items[list->len].ptr = ptr;
    list->items[list->len].len = len;
    list->len++;
}

static void tokenize(const char *line, size_t len, TokenList *out) {
    size_t i = 0;
    while (i < len) {
        unsigned char ch = (unsigned char)line[i];
        if (isspace(ch)) {
            i++;
            continue;
        }
        if (ch == '(' || ch == ')') {
            token_push(out, line + i, 1);
            i++;
            continue;
        }
        size_t start = i;
        while (i < len) {
            unsigned char c = (unsigned char)line[i];
            if (isspace(c) || c == '(' || c == ')') {
                break;
            }
            i++;
        }
        token_push(out, line + start, i - start);
    }
}

static bool tok_eq(Token t, const char *lit) {
    size_t lit_len = strlen(lit);
    return t.len == lit_len && memcmp(t.ptr, lit, lit_len) == 0;
}

static bool is_ident_tok(Token t) {
    if (t.len == 0) {
        return false;
    }
    unsigned char first = (unsigned char)t.ptr[0];
    if (!((first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z') || first == '_')) {
        return false;
    }
    for (size_t i = 1; i < t.len; i++) {
        unsigned char c = (unsigned char)t.ptr[i];
        bool ok = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_';
        if (!ok) {
            return false;
        }
    }
    return true;
}

static bool is_number_tok(Token t) {
    size_t i = 0;
    if (t.len == 0) {
        return false;
    }
    if (t.ptr[0] == '-') {
        i = 1;
        if (i >= t.len) {
            return false;
        }
    }
    size_t int_digits = 0;
    while (i < t.len && t.ptr[i] >= '0' && t.ptr[i] <= '9') {
        int_digits++;
        i++;
    }
    if (int_digits == 0) {
        return false;
    }
    if (i == t.len) {
        return true;
    }
    if (t.ptr[i] != '.') {
        return false;
    }
    i++;
    size_t frac_digits = 0;
    while (i < t.len && t.ptr[i] >= '0' && t.ptr[i] <= '9') {
        frac_digits++;
        i++;
    }
    return frac_digits > 0 && i == t.len;
}

static char *dup_tok(Token t) {
    char *s = (char *)malloc(t.len + 1);
    if (!s) {
        fprintf(stderr, "Allocation failed\n");
        exit(1);
    }
    memcpy(s, t.ptr, t.len);
    s[t.len] = '\0';
    return s;
}

typedef struct {
    const Token *tokens;
    size_t count;
    size_t pos;
} Parser;

static void free_arg_list(Expr **args, size_t count) {
    for (size_t i = 0; i < count; i++) {
        free_expr(args[i]);
    }
    free(args);
}

static Expr *parse_expr(Parser *p, EvalErr *err) {
    if (p->pos >= p->count) {
        *err = ERR_SYNTAX;
        return NULL;
    }
    Token tok = p->tokens[p->pos++];
    if (tok_eq(tok, ")")) {
        *err = ERR_SYNTAX;
        return NULL;
    }
    if (!tok_eq(tok, "(")) {
        if (is_number_tok(tok)) {
            char *num_str = dup_tok(tok);
            char *endp = NULL;
            double v = strtod(num_str, &endp);
            bool bad = (endp != num_str + tok.len);
            free(num_str);
            if (bad) {
                *err = ERR_SYNTAX;
                return NULL;
            }
            Expr *e = alloc_expr(EXPR_NUM);
            e->num = v;
            return e;
        }
        if (is_ident_tok(tok)) {
            Expr *e = alloc_expr(EXPR_VAR);
            e->name = dup_tok(tok);
            return e;
        }
        *err = ERR_SYNTAX;
        return NULL;
    }

    if (p->pos >= p->count || tok_eq(p->tokens[p->pos], ")")) {
        *err = ERR_SYNTAX;
        return NULL;
    }
    Token head = p->tokens[p->pos++];

    if (tok_eq(head, "let")) {
        if (p->pos >= p->count) {
            *err = ERR_SYNTAX;
            return NULL;
        }
        Token name = p->tokens[p->pos++];
        if (!is_ident_tok(name)) {
            *err = ERR_SYNTAX;
            return NULL;
        }
        Expr *val = parse_expr(p, err);
        if (!val) {
            return NULL;
        }
        Expr *body = parse_expr(p, err);
        if (!body) {
            free_expr(val);
            return NULL;
        }
        if (p->pos >= p->count || !tok_eq(p->tokens[p->pos], ")")) {
            free_expr(val);
            free_expr(body);
            *err = ERR_SYNTAX;
            return NULL;
        }
        p->pos++;
        Expr *e = alloc_expr(EXPR_LET);
        e->name = dup_tok(name);
        e->left = val;
        e->right = body;
        return e;
    }

    if (tok_eq(head, "call")) {
        if (p->pos >= p->count) {
            *err = ERR_SYNTAX;
            return NULL;
        }
        Token name = p->tokens[p->pos++];
        if (!is_ident_tok(name)) {
            *err = ERR_SYNTAX;
            return NULL;
        }
        Expr **args = NULL;
        size_t arg_count = 0;
        size_t arg_cap = 0;
        while (p->pos < p->count && !tok_eq(p->tokens[p->pos], ")")) {
            Expr *arg = parse_expr(p, err);
            if (!arg) {
                free_arg_list(args, arg_count);
                return NULL;
            }
            if (arg_count == arg_cap) {
                arg_cap = arg_cap ? arg_cap * 2 : 4;
                Expr **next = (Expr **)realloc(args, arg_cap * sizeof(Expr *));
                if (!next) {
                    free_expr(arg);
                    free_arg_list(args, arg_count);
                    exit(1);
                }
                args = next;
            }
            args[arg_count++] = arg;
        }
        if (p->pos >= p->count || !tok_eq(p->tokens[p->pos], ")")) {
            free_arg_list(args, arg_count);
            *err = ERR_SYNTAX;
            return NULL;
        }
        p->pos++;
        Expr *e = alloc_expr(EXPR_CALL);
        e->name = dup_tok(name);
        e->args = args;
        e->arg_count = arg_count;
        return e;
    }

    bool is_neg = tok_eq(head, "neg");
    bool is_add = tok_eq(head, "+");
    bool is_sub = tok_eq(head, "-");
    bool is_mul = tok_eq(head, "*");
    bool is_div = tok_eq(head, "/");

    if (is_neg || is_add || is_sub || is_mul || is_div) {
        Expr **args = NULL;
        size_t arg_count = 0;
        size_t arg_cap = 0;
        while (p->pos < p->count && !tok_eq(p->tokens[p->pos], ")")) {
            Expr *arg = parse_expr(p, err);
            if (!arg) {
                free_arg_list(args, arg_count);
                return NULL;
            }
            if (arg_count == arg_cap) {
                arg_cap = arg_cap ? arg_cap * 2 : 4;
                Expr **next = (Expr **)realloc(args, arg_cap * sizeof(Expr *));
                if (!next) {
                    free_expr(arg);
                    free_arg_list(args, arg_count);
                    exit(1);
                }
                args = next;
            }
            args[arg_count++] = arg;
        }
        if (p->pos >= p->count || !tok_eq(p->tokens[p->pos], ")")) {
            free_arg_list(args, arg_count);
            *err = ERR_SYNTAX;
            return NULL;
        }
        p->pos++;

        if (is_neg) {
            if (arg_count != 1) {
                free_arg_list(args, arg_count);
                *err = ERR_ARITY;
                return NULL;
            }
            Expr *e = alloc_expr(EXPR_NEG);
            e->left = args[0];
            free(args);
            return e;
        }

        if (arg_count != 2) {
            free_arg_list(args, arg_count);
            *err = ERR_ARITY;
            return NULL;
        }
        Expr *e = alloc_expr(EXPR_BIN);
        e->op = is_add ? OP_ADD : is_sub ? OP_SUB : is_mul ? OP_MUL : OP_DIV;
        e->left = args[0];
        e->right = args[1];
        free(args);
        return e;
    }

    *err = ERR_SYNTAX;
    return NULL;
}

typedef struct {
    const char *name;
    double value;
} Binding;

typedef struct {
    Binding *items;
    size_t len;
    size_t cap;
} Env;

static void env_push(Env *env, const char *name, double value) {
    if (env->len == env->cap) {
        size_t next_cap = env->cap ? env->cap * 2 : 16;
        Binding *next = (Binding *)realloc(env->items, next_cap * sizeof(Binding));
        if (!next) {
            fprintf(stderr, "Allocation failed\n");
            exit(1);
        }
        env->items = next;
        env->cap = next_cap;
    }
    env->items[env->len].name = name;
    env->items[env->len].value = value;
    env->len++;
}

static bool env_lookup(const Env *env, const char *name, double *out) {
    for (size_t i = env->len; i > 0; i--) {
        if (strcmp(env->items[i - 1].name, name) == 0) {
            *out = env->items[i - 1].value;
            return true;
        }
    }
    return false;
}

static double eval_expr(const Expr *e, Env *env, EvalErr *err) {
    switch (e->kind) {
        case EXPR_NUM:
            return e->num;
        case EXPR_VAR: {
            double val = 0.0;
            if (!env_lookup(env, e->name, &val)) {
                *err = ERR_UNBOUND_VAR;
                return 0.0;
            }
            return val;
        }
        case EXPR_NEG: {
            double v = eval_expr(e->left, env, err);
            if (*err != ERR_NONE) {
                return 0.0;
            }
            double out = -v;
            if (!isfinite(out)) {
                *err = ERR_DIV_ZERO;
                return 0.0;
            }
            return out;
        }
        case EXPR_BIN: {
            double l = eval_expr(e->left, env, err);
            if (*err != ERR_NONE) {
                return 0.0;
            }
            double r = eval_expr(e->right, env, err);
            if (*err != ERR_NONE) {
                return 0.0;
            }
            double out = 0.0;
            if (e->op == OP_ADD) {
                out = l + r;
            } else if (e->op == OP_SUB) {
                out = l - r;
            } else if (e->op == OP_MUL) {
                out = l * r;
            } else {
                if (r == 0.0) {
                    *err = ERR_DIV_ZERO;
                    return 0.0;
                }
                out = l / r;
            }
            if (!isfinite(out)) {
                *err = ERR_DIV_ZERO;
                return 0.0;
            }
            return out;
        }
        case EXPR_LET: {
            double val = eval_expr(e->left, env, err);
            if (*err != ERR_NONE) {
                return 0.0;
            }
            env_push(env, e->name, val);
            double res = eval_expr(e->right, env, err);
            env->len--;
            return res;
        }
        case EXPR_CALL: {
            size_t expected = 0;
            int fn_id = -1;
            if (strcmp(e->name, "abs") == 0) {
                expected = 1;
                fn_id = 0;
            } else if (strcmp(e->name, "min") == 0) {
                expected = 2;
                fn_id = 1;
            } else if (strcmp(e->name, "max") == 0) {
                expected = 2;
                fn_id = 2;
            } else if (strcmp(e->name, "pow") == 0) {
                expected = 2;
                fn_id = 3;
            } else if (strcmp(e->name, "clamp") == 0) {
                expected = 3;
                fn_id = 4;
            } else {
                *err = ERR_UNKNOWN_FN;
                return 0.0;
            }
            if (e->arg_count != expected) {
                *err = ERR_ARITY;
                return 0.0;
            }
            double vals[3] = {0.0, 0.0, 0.0};
            for (size_t i = 0; i < expected; i++) {
                vals[i] = eval_expr(e->args[i], env, err);
                if (*err != ERR_NONE) {
                    return 0.0;
                }
            }
            double out = 0.0;
            if (fn_id == 0) {
                out = fabs(vals[0]);
            } else if (fn_id == 1) {
                out = fmin(vals[0], vals[1]);
            } else if (fn_id == 2) {
                out = fmax(vals[0], vals[1]);
            } else if (fn_id == 3) {
                out = pow(vals[0], vals[1]);
            } else {
                out = fmin(fmax(vals[0], vals[1]), vals[2]);
            }
            if (!isfinite(out)) {
                *err = ERR_DIV_ZERO;
                return 0.0;
            }
            return out;
        }
    }
    *err = ERR_SYNTAX;
    return 0.0;
}

static char *read_file_text(const char *path, size_t *out_len) {
    FILE *fp = fopen(path, "rb");
    if (!fp) {
        fprintf(stderr, "Failed to open %s\n", path);
        exit(1);
    }
    size_t cap = 4096;
    size_t len = 0;
    char *buf = (char *)malloc(cap + 1);
    if (!buf) {
        fclose(fp);
        exit(1);
    }
    for (;;) {
        if (len == cap) {
            cap *= 2;
            char *next = (char *)realloc(buf, cap + 1);
            if (!next) {
                free(buf);
                fclose(fp);
                exit(1);
            }
            buf = next;
        }
        size_t n = fread(buf + len, 1, cap - len, fp);
        len += n;
        if (n == 0) {
            break;
        }
    }
    fclose(fp);
    buf[len] = '\0';
    *out_len = len;
    return buf;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: program <input_file>\n");
        return 1;
    }

    size_t file_len = 0;
    char *content = read_file_text(argv[1], &file_len);

    TokenList tokens = {NULL, 0, 0};
    Env env = {NULL, 0, 0};

    size_t i = 0;
    while (i < file_len) {
        size_t line_start = i;
        while (i < file_len && content[i] != '\n') {
            i++;
        }
        size_t line_end = i;
        if (i < file_len && content[i] == '\n') {
            i++;
        }

        while (line_start < line_end && isspace((unsigned char)content[line_start])) {
            line_start++;
        }
        while (line_end > line_start && isspace((unsigned char)content[line_end - 1])) {
            line_end--;
        }
        if (line_start == line_end || content[line_start] == '#') {
            continue;
        }

        tokens.len = 0;
        tokenize(content + line_start, line_end - line_start, &tokens);

        Parser parser = {tokens.items, tokens.len, 0};
        EvalErr err = ERR_NONE;
        Expr *expr = parse_expr(&parser, &err);
        if (expr && parser.pos != parser.count) {
            free_expr(expr);
            expr = NULL;
            err = ERR_SYNTAX;
        }

        if (expr && err == ERR_NONE) {
            env.len = 0;
            double val = eval_expr(expr, &env, &err);
            if (err == ERR_NONE) {
                double normalized = fabs(val) < 1e-12 ? 0.0 : val;
                printf("ok %.6f\n", normalized);
            } else {
                printf("error %s\n", error_tag(err));
            }
        } else {
            printf("error %s\n", error_tag(err));
        }

        free_expr(expr);
    }

    free(env.items);
    free(tokens.items);
    free(content);
    return 0;
}
