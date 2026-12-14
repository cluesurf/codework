// Embeds directly inside C/Rust hosts via QuickJS (JS_Eval) or V8:
// JSValue result = JS_Eval(ctx, "6 * 7", 5, "<script>", JS_EVAL_TYPE_GLOBAL);
function hostRunScript() {
  return 6 * 7
}

console.log(hostRunScript())
