% Deterministic reference-counted destruction with __add_destroy
private variable cleanup_log = {};

typedef struct { label } TrackedBuffer_Type;

private define destroy_buffer(buf)
{
   list_append(cleanup_log, "deinit:" + buf.label);
}
__add_destroy(TrackedBuffer_Type, &destroy_buffer);

define make_buffer(label)
{
   variable buf = @TrackedBuffer_Type;
   buf.label = label;
   return buf;
}

variable first = make_buffer("alpha");
variable second = first;
first = NULL;
vmessage("after clearing first:  count=%d", length(cleanup_log));
second = NULL;
vmessage("after clearing second: count=%d entry=%s", length(cleanup_log), cleanup_log[0]);
