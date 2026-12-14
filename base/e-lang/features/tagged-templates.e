def escapeHtml__quasiParser {
    to valueMaker(template :String) {
        return def maker {
            to substitute(args) :String {
                var out := template
                for i => raw in args {
                    def safe := `$raw`.replaceAll("<", "&lt;").replaceAll(">", "&gt;")
                    out := out.replaceAll(`$${$i}`, safe)
                }
                return out
            }
        }
    }
}

def untrusted := "<script>alert(1)</script>"
println(escapeHtml`<p>$untrusted</p>`)
