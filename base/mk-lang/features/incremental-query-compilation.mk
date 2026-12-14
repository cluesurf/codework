// Module B depends on unchanged module A; editing Compute's body reuses
// cached syntax and type queries for module A (`mk build --trace`).
import src.module_a

export Compute(x: int): int {
    return module_a.BaseOffset() + x * 2
}

export Main(sys: &System): WriteError!void {
    value := Compute(7)
    try sys.Print("{value}\n", (value))
}
