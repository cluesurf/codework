# Host C embedding via libjulia (<julia.h>):
# jl_init();
# jl_value_t *value = jl_eval_string("6 * 7");
# int64_t result = jl_unbox_int64(value); // 42
# jl_atexit_hook(0);

function host_run_script(expression::String)::Int
    return Int(eval(Meta.parse(expression)))
end

println("host_run_script(\"6 * 7\") -> ", host_run_script("6 * 7"))
