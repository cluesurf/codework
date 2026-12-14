# META6.json manifest for zef (Raku's standard ecosystem package manager):
#   {
#     "name": "hello-demo",
#     "version": "0.1.0",
#     "raku": "6.d",
#     "provides": { "Hello::Demo": "lib/Hello/Demo.rakumod" }
#   }
# Build and test with: zef install . --deps-only && zef test .

sub build-greeting(Str $package-name --> Str) {
    "built:$package-name"
}

say build-greeting('hello-demo');
