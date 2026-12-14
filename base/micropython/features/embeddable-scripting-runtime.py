# Host C embedding via MicroPython embed port (<port/micropython_embed.h>):
# mp_embed_init(heap, sizeof(heap), stack_top);
# mp_embed_exec_str("result = 6 * 7");
# mp_embed_deinit();


def host_run_script(expression):
    code = compile(expression, "<embedded>", "eval")
    return int(eval(code, {}, {}))


print(host_run_script("6 * 7"))
