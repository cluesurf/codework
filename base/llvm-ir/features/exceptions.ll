; Unwind exception handling with invoke and landingpad
declare i32 @__gxx_personality_v0(...)
declare ptr @__cxa_allocate_exception(i64)
declare void @__cxa_throw(ptr, ptr, ptr)

define i32 @parsePositive(i32 %n) {
entry:
  %ok = icmp sgt i32 %n, 0
  br i1 %ok, label %valid, label %fail
valid:
  ret i32 %n
fail:
  %ex = call ptr @__cxa_allocate_exception(i64 4)
  call void @__cxa_throw(ptr %ex, ptr null, ptr null)
  unreachable
}

define i32 @safeParse(i32 %n) personality ptr @__gxx_personality_v0 {
entry:
  %val = invoke i32 @parsePositive(i32 %n) to label %ok unwind label %catch
ok:
  ret i32 %val
catch:
  %lp = landingpad { ptr, i32 } catch ptr null
  ret i32 0
}
