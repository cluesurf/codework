# Mojo executables start at the required `main` entry point and exit 0 on return.
fn banner() -> String:
    return "ready"


fn main():
    print(banner())
