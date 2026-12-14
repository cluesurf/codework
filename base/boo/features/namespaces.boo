# Boo declares a file-level namespace directive without a trailing colon.
namespace Formatting

final class Csv:
    static def format(values as (string)) as string:
        return join(values, ",")

final class Tsv:
    static def format(values as (string)) as string:
        return join(values, "\t")

row = ("a", "b")
print(Formatting.Csv.format(row))  # a,b
print(Formatting.Tsv.format(row))  # a\tb
