// Flix provides native 0x hexadecimal literals and Int32.parse for binary and octal radices.
def main(): Unit \ IO =
    let hexValue = 0x2A;
    let binValue = Int32.parse(2, "101010") |> Result.getWithDefault(0);
    let octValue = Int32.parse(8, "52") |> Result.getWithDefault(0);
    println((binValue, octValue, hexValue));
    println(binValue == 42 and octValue == 42 and hexValue == 42)
