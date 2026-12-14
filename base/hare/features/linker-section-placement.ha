// Hare emits each exported symbol into its own ELF section (.rodata.BOOT_MAGIC)
// so a firmware linker script can pin it at a fixed output section:
//   SECTIONS { .boot_header : { KEEP(*(.rodata.BOOT_MAGIC)) } }
// Build with: hare build -T boot.ld -o firmware.elf .
export const @symbol("BOOT_MAGIC") boot_magic: u32 = 0xCAFEBABE;

export fn read_boot_magic() u32 = {
	return boot_magic;
};
