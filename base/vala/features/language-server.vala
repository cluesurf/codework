// Vala Language Server (vala-language-server / libvala) provides LSP
// hover type signatures and go-to-definition:
// Hover on greet reports: string greet (string name)
public string greet (string name) {
    return @"Hello, $name!";
}

void main () {
    print ("%s\n", greet ("Ada"));
}
