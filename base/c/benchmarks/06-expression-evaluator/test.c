#include "code.c"
#include <ctype.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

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
