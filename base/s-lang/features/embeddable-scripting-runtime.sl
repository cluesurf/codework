% S-Lang embeds in C hosts via SLang_init_slang(), SLang_load_string(), and SLang_pop_integer()
% Within an embedded S-Lang state, scripts evaluate dynamically and leave results on the stack
define host_run_script(snippet)
{
   variable wrapper = "define _host_eval_fn() { " + snippet + "; }";
   eval(wrapper);
   return _host_eval_fn();
}

variable answer = host_run_script("return 6 * 7");
vmessage("embedded result = %d", answer);
