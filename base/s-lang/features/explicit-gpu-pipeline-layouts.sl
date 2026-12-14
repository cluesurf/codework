% Explicit descriptor bindings validated before running a vectorized compute pass
typedef struct { group, binding, data } BufferBinding_Type;

define bind_buffer(group, binding, data)
{
   variable slot = @BufferBinding_Type;
   slot.group = group;
   slot.binding = binding;
   slot.data = data;
   return slot;
}

define dispatch_double(in_slot, out_slot)
{
   if ((in_slot.group != 0) || (in_slot.binding != 0) ||
       (out_slot.group != 0) || (out_slot.binding != 1))
   {
      throw InvalidParmError, "layout mismatch";
   }
   out_slot.data = 2 * in_slot.data;
}

variable input_buf = bind_buffer(0, 0, [2, 4, 6]);
variable output_buf = bind_buffer(0, 1, Int_Type[3]);
dispatch_double(input_buf, output_buf);
vmessage("output = [%d, %d, %d]", output_buf.data[0], output_buf.data[1], output_buf.data[2]);
