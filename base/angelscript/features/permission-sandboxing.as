// Host sandboxes AngelScript modules via selective API registration and access masks
// (granting readFile for ./config.json while withholding network functions).
void main() {
    string text = readFile("./config.json");
    print("bytes=" + text.length() + "\n");
    try {
        requirePermission("net");
    } catch {
        print("network denied\n");
    }
}
