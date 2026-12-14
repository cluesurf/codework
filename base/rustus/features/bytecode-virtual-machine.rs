// #[rustus::compile] emits Scalus SIR lowered to flat Plutus V3 UPLC bytecode
// and executed deterministically on the Plutus CEK virtual machine.
#[rustus::compile]
pub fn hello() -> String {
    String::from("Hello, Ada!")
}

fn main() {
    println!("{}", hello());
}
