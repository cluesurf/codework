% Pass variable references with & and dereference them with @ to mutate caller storage
define swap_values(left, right)
{
   variable saved = @left;
   @left = @right;
   @right = saved;
}

variable alpha = 10;
variable beta = 25;
swap_values(&alpha, &beta);
vmessage("alpha=%d beta=%d", alpha, beta);

alpha = -1;
beta = 4;
swap_values(&alpha, &beta);
vmessage("alpha=%d beta=%d", alpha, beta);
