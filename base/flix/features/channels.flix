def channelDouble(): Int32 \ IO =
    region rc {
        let (tx, rx) = Channel.unbuffered();
        spawn Channel.send(21, tx) @ rc;
        let received = Channel.recv(rx);
        received * 2
    }

def main(): Unit \ IO =
    println(channelDouble())
