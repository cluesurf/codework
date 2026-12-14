def sendPing(target, replyTo) {
    target <- ping(replyTo)
}

def localResponder {
    to ping(replyTo) { replyTo <- pong("pong") }
}
def printer {
    to pong(msg :String) { println(msg) }
}

sendPing(localResponder, printer)
# Identical syntax works for a remote CapTP reference:
# def remoteResponder := introducer.sturdyFromURI("captp://...").getRcvr()
# sendPing(remoteResponder, printer)
