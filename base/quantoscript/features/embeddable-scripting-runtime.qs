# Host C99 embedding via the single-file quantoscript.h amalgamation:
# qs_state *state = qs_state_new();
# qs_value result = qs_eval(state, "return 6 * 7");
# long answer = qs_to_int(result); /* 42 */
# qs_state_free(state);

func embedded_entry() {
    return 6 * 7
}

print(embedded_entry())
