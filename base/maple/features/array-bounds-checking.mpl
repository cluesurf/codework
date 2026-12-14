# Array indexing enforces declared index bounds and raises an error on out-of-range access.
ReadAt := proc(nums::Array, idx::integer)
    return nums[idx];
end proc:

nums := Array(0..2, [10, 20, 30]):
print(ReadAt(nums, 2)); # 30

try
    ReadAt(nums, 5);
catch:
    print("runtime bounds error caught");
end try:
