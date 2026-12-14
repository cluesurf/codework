LOCAL DIMENSION nums[3]
nums[1] = 10
nums[2] = 20
nums[3] = 30

? readAt(@nums, 2)  && 30
? readAt(@nums, 5)  && Error 1234: Subscript is outside defined range

FUNCTION readAt(nums, index)
  EXTERNAL ARRAY nums
  LOCAL loEx
  TRY
    RETURN nums[index + 1]
  CATCH TO loEx
    RETURN "Error " + TRANSFORM(loEx.ErrorNo) + ": " + loEx.Message
  ENDTRY
ENDFUNC
