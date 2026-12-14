trait Printable[a] {
    pub def render(value: a): String
}

instance Printable[Int32] {
    pub def render(value: Int32): String = Int32.toString(value)
}

instance Printable[Bool] {
    pub def render(value: Bool): String = if (value) "true" else "false"
}

def formatPair(x: a, y: b): String with Printable[a], Printable[b] =
    "${Printable.render(x)}, ${Printable.render(y)}"

def main(): Unit \ IO =
    println(formatPair(7, true))
