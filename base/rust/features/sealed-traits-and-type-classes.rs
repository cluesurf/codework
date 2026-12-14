mod billing {
    mod private {
        pub trait Sealed {}
        impl Sealed for super::Card {}
        impl Sealed for super::Cash {}
    }

    pub struct Card;
    pub struct Cash;

    pub trait PaymentKind: private::Sealed {
        fn label(&self) -> &'static str;
    }

    impl PaymentKind for Card { fn label(&self) -> &'static str { "card" } }
    impl PaymentKind for Cash { fn label(&self) -> &'static str { "cash" } }
}

fn describe_payment(kind: &impl billing::PaymentKind) -> &'static str {
    kind.label()
}

fn main() {
    println!("{} {}", describe_payment(&billing::Card), describe_payment(&billing::Cash));
}
