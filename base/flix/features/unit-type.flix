def recordPing(): Unit = ()

def verifyUnit(): Bool =
    let done = recordPing();
    done == ()

def main(): Unit \ IO =
    println(verifyUnit())
