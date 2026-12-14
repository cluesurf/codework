trait Renderable {
    fn render(&self) -> String;
}

struct TextNode(&'static str);
struct NumberNode(i32);

impl Renderable for TextNode {
    fn render(&self) -> String { self.0.to_string() }
}

impl Renderable for NumberNode {
    fn render(&self) -> String { self.0.to_string() }
}

fn render_all(items: &[Box<dyn Renderable>]) -> Vec<String> {
    items.iter().map(|item| item.render()).collect()
}

fn main() {
    let packed: Vec<Box<dyn Renderable>> = vec![Box::new(TextNode("hi")), Box::new(NumberNode(9))];
    let rendered = render_all(&packed);
    assert_eq!(rendered, vec!["hi", "9"]);
    println!("{rendered:?}");
}
