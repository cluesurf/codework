; Bare-metal freestanding IR with zero libc or OS dependencies
target triple = "thumbv7em-none-eabihf"

define i32 @add_mmio(i32 %a, i32 %b) #0 {
entry:
  %sum = add i32 %a, %b
  ret i32 %sum
}

attributes #0 = { nounwind "no-builtins" }
