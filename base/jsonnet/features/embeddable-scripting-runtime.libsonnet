// Host C embedding via libjsonnet (<libjsonnet.h>):
// struct JsonnetVm *vm = jsonnet_make();
// int error = 0;
// char *out = jsonnet_evaluate_snippet(vm, "inline", "6 * 7", &error);
// // out == "42\n"
// jsonnet_realloc(vm, out, 0);
// jsonnet_destroy(vm);

local expressionResult = 6 * 7;

{
  result: expressionResult,   // 42
}
