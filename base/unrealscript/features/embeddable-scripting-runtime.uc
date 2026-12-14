class EmbeddedEval extends Object native;

// Invoked by host C++ via UObject::ProcessEvent(FindFunctionChecked("EvalExpr"))
event int EvalExpr() {
    return 6 * 7;
}
