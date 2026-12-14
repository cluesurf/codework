def csv__quasiParser {
    to valueMaker(template :String) {
        return def maker {
            to substitute(args) :String {
                var out := template
                for i => value in args {
                    def text := `$value`
                    def cell := if (text.includes(",")) { `"$text"` } else { text }
                    out := out.replaceAll(`$${$i}`, cell)
                }
                return out
            }
        }
    }
}

def city := "Portland, OR"
def zip := 97201
println(csv`$city,$zip`)
