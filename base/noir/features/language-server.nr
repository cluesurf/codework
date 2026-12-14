// `nargo lsp` exposes hover type info `pub fn greet(name: str<3>) -> fmtstr<14, (str<3>,)>`
// and go-to-definition across Noir workspaces over LSP.
pub fn greet(name: str<3>) -> fmtstr<14, (str<3>,)> {
    f"Hello, {name}!"
}

#[test]
fn test_language_server() {
    println(greet("Ada"));
}
