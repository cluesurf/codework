; Release/Acquire synchronization between producer and consumer
@payload = global i32 0, align 4
@ready = global i8 0, align 1

define void @produce() {
entry:
  store i32 42, ptr @payload, align 4
  store atomic i8 1, ptr @ready release, align 1
  ret void
}

define i32 @consume() {
spin:
  %flag = load atomic i8, ptr @ready acquire, align 1
  %done = icmp ne i8 %flag, 0
  br i1 %done, label %read, label %spin
read:
  %val = load i32, ptr @payload, align 4
  ret i32 %val
}
