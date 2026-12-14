; Address spaces: 1 = global storage, 3 = workgroup shared, 4 = uniform constant
@tile = addrspace(3) global [4 x i32] undef, align 4

define void @addBias(ptr addrspace(4) %biasPtr, ptr addrspace(1) %values, i64 %idx) {
entry:
  %bias = load i32, ptr addrspace(4) %biasPtr, align 4
  %gptr = getelementptr inbounds i32, ptr addrspace(1) %values, i64 %idx
  %val = load i32, ptr addrspace(1) %gptr, align 4
  %lane = and i64 %idx, 3
  %tptr = getelementptr inbounds [4 x i32], ptr addrspace(3) @tile, i64 0, i64 %lane
  store i32 %val, ptr addrspace(3) %tptr, align 4
  %cached = load i32, ptr addrspace(3) %tptr, align 4
  %updated = add i32 %cached, %bias
  store i32 %updated, ptr addrspace(1) %gptr, align 4
  ret void
}
