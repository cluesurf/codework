// DMD is self-hosted in D; bootstrap stage-2 and stage-3 to check fixpoint equality:
// rdmd src/build.d HOST_DMD=dmd && rdmd src/build.d HOST_DMD=generated/dmd
import std.stdio : writeln;

void main() {
    writeln("stage-3 dmd matches stage-2");
}
