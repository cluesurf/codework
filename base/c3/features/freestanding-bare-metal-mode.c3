// Freestanding build: c3c compile --use-stdlib=no --link-libc=no --no-entry -c freestanding-bare-metal-mode.c3
module freestanding_bare_metal_mode;

fn uint add_mmio(uint a, uint b) @export("add_mmio")
{
	return a + b;
}
