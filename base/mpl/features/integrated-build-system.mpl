// Built via `mplc build` using the integrated project manifest.
project greet_cli {
  target = executable("greet-cli");
  entry = "src/main.mpl";
  optimize = release;
}

print("Hello from greet-cli");
