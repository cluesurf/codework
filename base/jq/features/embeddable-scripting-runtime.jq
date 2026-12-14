# Embedded in a host C program via libjq (<jq.h>):
#   jq_state *state = jq_init();
#   jq_compile(state, "6 * 7");
#   jq_start(state, jv_null(), 0);
#   jv out = jq_next(state); // jv_number_value(out) == 42
#   jv_free(out);
#   jq_teardown(&state);

def computeAnswer:
  6 * 7;

computeAnswer
