def _run_sandboxed_impl(ctx):
    out = ctx.actions.declare_file(ctx.label.name + ".out")
    # Only declared inputs are mounted in the sandbox; network access is blocked.
    ctx.actions.run(
        inputs = [ctx.file.config],
        outputs = [out],
        executable = ctx.executable.tool,
        arguments = [ctx.file.config.path, out.path],
        execution_requirements = {"block-network": "1"},
    )
    return [DefaultInfo(files = depset([out]))]

sandboxed_check = rule(
    implementation = _run_sandboxed_impl,
    attrs = {
        "config": attr.label(allow_single_file = [".json"], mandatory = True),
        "tool": attr.label(executable = True, cfg = "exec", mandatory = True),
    },
)
