sender(ch: chan of string, done: chan of string) {
    ch <-= "ping"; # blocks until receiver accepts
    done <-= "sent";
}

run(): (string, string) {
    ch := chan of string;
    done := chan of string;
    spawn sender(ch, done);
    msg := <-ch;
    status := <-done;
    return (msg, status);
}
