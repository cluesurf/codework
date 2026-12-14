// Separate namespaces qualify identically named symbols cleanly
namespace csv
def format(x: string) -> string:
    return x + ","

namespace tsv
def format(x: string) -> string:
    return x + "\t"

namespace main
print(csv.format("ada"))
print(tsv.format("ada"))
