def shadowedDouble(): Int32 =
    let value = "42";
    let value = Int32.fromString(value) |> Option.getWithDefault(0);
    let value = value * 2;
    value

def main(): Unit \ IO =
    println(shadowedDouble())
