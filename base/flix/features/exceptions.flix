import java.lang.IllegalArgumentException

def parsePositive(text: String): Int32 \ IO =
    match Int32.fromString(text) {
        case Some(n) if n > 0 => n
        case _                => throw new IllegalArgumentException("Non-positive input: ${text}")
    }

def safePositive(text: String): Int32 \ IO =
    try {
        parsePositive(text)
    } catch {
        case _: IllegalArgumentException => 0
    }

def main(): Unit \ IO =
    println(safePositive("12"));
    println(safePositive("-4"))
