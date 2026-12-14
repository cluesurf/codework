// HolyC compiles directly for ring-0 bare metal with zero libc or OS runtime
U32 AddMmio(U32 a, U32 b)
{
  return a + b;
}

U0 WriteMmioReg(U32 *mmio_addr, U32 a, U32 b)
{
  *mmio_addr = AddMmio(a, b);
}
