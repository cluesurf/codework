def sendAndDrainBuffered(): List[Int32] \ IO =
    let (tx, rx) = Channel.buffered(2);
    Channel.send(10, tx);
    Channel.send(20, tx);
    let first = Channel.recv(rx);
    let second = Channel.recv(rx);
    List#{first, second}

def main(): Unit \ IO =
    println(sendAndDrainBuffered())
