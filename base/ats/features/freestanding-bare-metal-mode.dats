// Compile to a freestanding object with zero libc or heap linkage:
//   patsopt -o add_mmio_dats.c -d freestanding-bare-metal-mode.dats
//   cc -O2 -ffreestanding -nostdlib -I"$PATSHOME" -I"$PATSHOME/ccomp/runtime" -c add_mmio_dats.c
#define ATS_DYNLOADFLAG 0

staload "prelude/SATS/integer_fixed.sats"

extern fun add_mmio (left: uint32, right: uint32): uint32 = "ext#add_mmio"

implement add_mmio (left, right) = left + right
