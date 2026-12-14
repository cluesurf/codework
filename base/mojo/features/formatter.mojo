# Format into canonical Mojo style: mojo format main.mojo
fn greet(name: String) -> String:
    return "Hello, " + name + "!"


fn main():
    print(greet("Ada"))
