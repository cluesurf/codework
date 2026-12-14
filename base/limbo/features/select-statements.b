selectReady(): string {
    chA := chan[1] of string;
    chB := chan[1] of string;
    chA <-= "readyA";
    alt {
    msg := <-chA =>
        return msg;
    msg := <-chB =>
        return msg;
    }
}
