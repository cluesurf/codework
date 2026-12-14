// Self-hosted V compiler bootstrap fixpoint (`v self` rebuilds V with itself):
// v -o stage2 cmd/v
// ./stage2 -o stage3 cmd/v
// cmp stage2 stage3
import v.util.version

fn main() {
	println(version.full_v_version(false))
}
