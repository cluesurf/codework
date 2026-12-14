trait Container[c] {
    type Item
    pub def get(box: c): Container.Item[c]
}

enum IntBox(Int32)

instance Container[IntBox] {
    type Item = Int32
    pub def get(box: IntBox): Int32 = match box {
        case IntBox.IntBox(value) => value
    }
}

def main(): Unit \ IO =
    println(Container.get(IntBox.IntBox(42)))
