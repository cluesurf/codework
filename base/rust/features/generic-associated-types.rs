trait LendingIterator {
    type Item<'a> where Self: 'a;
    fn next<'a>(&'a mut self) -> Option<Self::Item<'a>>;
}

struct Windows2<'s, T> { slice: &'s [T], index: usize }

impl<'s, T> LendingIterator for Windows2<'s, T> {
    type Item<'a> = (&'a T, &'a T) where Self: 'a;
    fn next<'a>(&'a mut self) -> Option<Self::Item<'a>> {
        if self.index + 1 >= self.slice.len() { return None; }
        let pair = (&self.slice[self.index], &self.slice[self.index + 1]);
        self.index += 1;
        Some(pair)
    }
}

fn main() {
    let data = [1, 2, 3];
    let mut iter = Windows2 { slice: &data, index: 0 };
    while let Some(pair) = iter.next() {
        println!("{pair:?}");
    }
}
