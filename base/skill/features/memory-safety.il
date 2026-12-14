; Bounds-checked vector slice read followed by safe mutation
procedure(sumSlice(vec count)
  let(((acc 0) (i 0))
    while(i < count
      acc = acc + vec[i]
      i = i + 1
    )
    acc
  )
)

declare(nums[4])
nums[0] = 10  nums[1] = 20  nums[2] = 30  nums[3] = 40
printf("sum=%d\n" sumSlice(nums 3))
nums[0] = 99
