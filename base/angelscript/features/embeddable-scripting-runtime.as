// Host C++ embedding via <angelscript.h>:
// asIScriptEngine *engine = asCreateScriptEngine();
// mod->AddScriptSection("calc", "int compute() { return 6 * 7; }");
// mod->Build(); ctx->Prepare(mod->GetFunctionByDecl("int compute()"));
// ctx->Execute(); int result = ctx->GetReturnDWord(); // 42
// ctx->Release(); engine->ShutDownAndRelease();

int compute() {
    return 6 * 7;
}

void main() {
    print(compute() + "\n");
}
