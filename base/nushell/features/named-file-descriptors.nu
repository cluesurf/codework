# Nushell redirects named streams (`o>` stdout, `e>` stderr, `o+e>` both)
# directly to path variables without hardcoded numeric file descriptors.
let output_descriptor = (mktemp --tmpdir --suffix ".txt")

^printf "line one" o> $output_descriptor
let content = (open --raw $output_descriptor)

print $content
