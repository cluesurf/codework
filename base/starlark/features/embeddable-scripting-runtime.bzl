# Host runtimes embed Starlark directly (e.g. starlark-go `starlark.ExecFile` or
# starlark-rust `Evaluator::eval_module`) to evaluate isolated expressions safely.
def compute_embedded():
    return 6 * 7

RESULT = compute_embedded()
print(RESULT)  # 42
