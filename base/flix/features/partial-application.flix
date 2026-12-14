def formatTag(prefix: String, text: String): String =
    "${prefix}${text}"

def main(): Unit \ IO =
    let infoLog = formatTag("[info] ");
    println(infoLog("ready"))
