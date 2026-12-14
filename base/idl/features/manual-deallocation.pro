FUNCTION sum_and_free_heap_array
  COMPILE_OPT idl2
  ptr = PTR_NEW([5L, 10L, 15L, 20L])
  total_val = TOTAL(*ptr, /INTEGER)
  PTR_FREE, ptr
  ptr = PTR_NEW()
  RETURN, [total_val, LONG(PTR_VALID(ptr))]
END

PRINT, sum_and_free_heap_array()
END
