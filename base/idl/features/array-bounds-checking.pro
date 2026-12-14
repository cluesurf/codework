FUNCTION read_at, nums, index
  COMPILE_OPT idl2
  RETURN, nums[index]
END

FUNCTION safe_read_at, nums, index
  COMPILE_OPT idl2
  CATCH, err
  IF err NE 0 THEN BEGIN
    CATCH, /CANCEL
    RETURN, -1L
  ENDIF
  RETURN, read_at(nums, index)
END

nums = [10L, 20L, 30L]
PRINT, safe_read_at(nums, 2L)
PRINT, safe_read_at(nums, 5L)
END
