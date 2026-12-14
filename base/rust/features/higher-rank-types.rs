trait SliceMeasure {
    fn measure<T>(&self, items: &[T]) -> usize;
}

struct Length;

impl SliceMeasure for Length {
    fn measure<T>(&self, items: &[T]) -> usize {
        items.len()
    }
}

fn apply_to_both(transform: &impl SliceMeasure, numbers: &[i32], words: &[&str]) -> (usize, usize) {
    (transform.measure(numbers), transform.measure(words))
}

fn apply_for_all_lifetimes<F>(measure: F, first: &str, second: &str) -> (usize, usize)
where
    F: for<'a> Fn(&'a str) -> usize,
{
    (measure(first), measure(second))
}

fn main() {
    assert_eq!(apply_to_both(&Length, &[1, 2, 3], &["a", "b"]), (3, 2));
    assert_eq!(apply_for_all_lifetimes(str::len, "rust", "hrtb"), (4, 4));
}
