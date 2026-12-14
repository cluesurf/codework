// Compile OS-free object with zero libc or runtime linkage:
// odin build . -target:freestanding_amd64_sysv -build-mode:obj -no-crt -out:mmio.o
package baremetal

@(export)
add_mmio :: proc "c" (a, b: u32) -> u32 {
	return a + b
}
