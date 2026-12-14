% S-Lang evaluates verbatim code blocks dynamically and embeds C modules via SLang_add_intrinsic_function
private variable embedded_add_block =
   "define _embedded_add(a, b) { return a + b; }";

eval(embedded_add_block);

define add_fast(a, b)
{
   % Host integers bind directly into the evaluated block entry point
   return _embedded_add(int(a), int(b));
}

vmessage("add_fast(7, 5)  = %d", add_fast(7, 5));
vmessage("add_fast(-3, 9) = %d", add_fast(-3, 9));
