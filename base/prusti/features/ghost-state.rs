use prusti_contracts::*;

struct BoundedStack {
    items: [i32; 8],
    len: usize,
    history: Ghost<Seq<i32>>,
}

impl BoundedStack {
    fn new() -> Self {
        Self { items: [0; 8], len: 0, history: ghost! { Seq::empty() } }
    }

    #[requires(self.len < 8)]
    #[ensures(self.len == old(self.len) + 1)]
    #[ensures(self.items[self.len - 1] == value)]
    #[ensures(self.history.len() == old(self.history.len()) + 1)]
    fn push(&mut self, value: i32) {
        self.items[self.len] = value;
        self.len += 1;
        self.history = ghost! {
            self.history.concat(Seq::single(value))
        };
    }
}

fn main() {
    let mut stack = BoundedStack::new();
    stack.push(10);
    assert_eq!(stack.items[stack.len - 1], 10);
}
