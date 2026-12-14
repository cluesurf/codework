MAIN
  DEFINE nums ARRAY[3] OF INTEGER
  LET nums[1] = 10
  LET nums[2] = 20
  LET nums[3] = 30
  DISPLAY readAt(nums[1], nums[2], nums[3], 3)
  -- Accessing nums[5] raises runtime error -1314 (array index out of bounds).
END MAIN

FUNCTION readAt(a, b, c, idx)
  DEFINE a, b, c, idx INTEGER
  DEFINE arr ARRAY[3] OF INTEGER
  LET arr[1] = a
  LET arr[2] = b
  LET arr[3] = c
  RETURN arr[idx]
END FUNCTION
