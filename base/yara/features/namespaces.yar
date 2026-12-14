import "math"
import "hash"

rule QualifiedModuleNamespaces
{
    condition:
        // Symbols stay qualified under their module namespace without collision
        math.min(10, 20) == 10 and
        hash.md5(0, filesize) != ""
}
