wit_bindgen::generate!({
    inline: r#"
        package demo:greeter;
        interface greeter {
            record person { name: string, age: u32 }
            greet: func(p: person) -> string;
        }
        world app { export greeter; }
    "#,
});

struct Component;

impl exports::demo::greeter::greeter::Guest for Component {
    fn greet(p: exports::demo::greeter::greeter::Person) -> String {
        format!("Hello, {} ({})", p.name, p.age)
    }
}

export!(Component);
