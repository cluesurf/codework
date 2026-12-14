def makeSandbox(configFile) {
    # Endow only config.json read authority; omit network capability entirely.
    def sandboxScope := safeScope.with("configFile", def _ {
        to readText() :String { return configFile.getText() }
    })
    return def sandbox {
        to run(expr) { return expr.eval(sandboxScope) }
    }
}

def box := makeSandbox(<file:./config.json>)
println(box.run(e`configFile.readText()`))
try {
    box.run(e`http__uriGetter.get("//example.com")`)
} catch denied {
    println(`sandbox denied: $denied`)
}
