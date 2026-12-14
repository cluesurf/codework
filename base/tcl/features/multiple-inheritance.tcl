oo::class create Printable {
    method printLabel {} { return "label" }
}

oo::class create Serializable {
    method toBytes {} { return {1 2} }
}

oo::class create Document {
    superclass Printable Serializable
}

set doc [Document new]
puts "[$doc printLabel] [$doc toBytes]"
