@ Direct hard-float call to C math hypot(3.0, 4.0) -> 5.0 in d0 with zero wrapper overhead
.syntax unified
.fpu vfpv3
.extern hypot
.global call_hypot
call_hypot:
    push {lr}
    vldr.f64 d0, .Lthree
    vldr.f64 d1, .Lfour
    bl hypot
    pop {pc}
.balign 8
.Lthree: .double 3.0
.Lfour:  .double 4.0
