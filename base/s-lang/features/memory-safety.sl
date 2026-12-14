% S-Lang enforces bounds-checked arrays and deterministic reference counting without a tracing GC
define sum_slice(values)
{
   return sum(values);
}

variable items = [2, 4, 6];
variable total = sum_slice(items[[0:2]]);
items = [items, 8];
vmessage("sum=%d len=%d", total, length(items));
