// Build Wasm: c3c compile --reloc=none --target wasm32 -g0 --link-libc=no --no-entry webassembly-target.c3
module webassembly_target;

fn int add(int a, int b) @export("add") @wasm
{
	return a + b;
}
