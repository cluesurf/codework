MACHINE BoundsCheck
CONSTANTS nums
PROPERTIES
  nums : seq(INT) & nums = [10, 20, 30]
OPERATIONS
  val <-- readAt(idx) =
  PRE idx : dom(nums)
  THEN
    // Valid index 3 returns 30; out-of-bounds index 5 fails precondition check
    val := nums(idx)
  END
END
