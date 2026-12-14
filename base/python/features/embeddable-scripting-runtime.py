# Host C embedding via CPython C API (<Python.h>):
# Py_Initialize();
# PyObject *value = PyRun_String("6 * 7", Py_eval_input, globals, globals);
# long result = PyLong_AsLong(value);  // 42
# Py_DECREF(value);
# Py_FinalizeEx();


def host_run_script(expression: str) -> int:
    code = compile(expression, "<embedded>", "eval")
    return int(eval(code, {"__builtins__": {}}, {}))


print(host_run_script("6 * 7"))
