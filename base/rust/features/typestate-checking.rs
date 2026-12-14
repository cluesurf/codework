use std::marker::PhantomData;

struct Open;
struct Closed;
struct Socket<State>(PhantomData<State>);

fn open_socket() -> Socket<Open> { Socket(PhantomData) }
fn read(_socket: &Socket<Open>) -> &'static str { "data" }
fn close(_socket: Socket<Open>) -> Socket<Closed> { Socket(PhantomData) }

fn main() {
    let sock = open_socket();
    println!("{}", read(&sock));
    let _closed = close(sock);
    // read(&_closed) fails to compile: expected Socket<Open>, found Socket<Closed>.
}
