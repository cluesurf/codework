def selectReadyChannel(): String \ IO =
    let (txA, rxA) = Channel.buffered(1);
    let (_txB, rxB) = Channel.buffered(1);
    Channel.send("readyA", txA);
    select {
        case msg <- rxA => msg
        case msg <- rxB => msg
    }

def main(): Unit \ IO =
    println(selectReadyChannel())
