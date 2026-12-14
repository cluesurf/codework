macro package getters

import std.ast.*

public macro makeGetters(input: Tokens): Tokens {
    let decl = (parseDecl(input) as StructDecl).getOrThrow()
    let getters = Tokens()
    for (member in decl.body.decls) {
        match (member as VarDecl) {
            case Some(field) =>
                let fieldName = field.identifier
                let getterName = Token(TokenKind.IDENTIFIER, "get" + fieldName.value.toAsciiTitle())
                let fieldType = field.declType
                getters.append(quote(
                    public func $(getterName)(): $(fieldType) {
                        return this.$(fieldName)
                    }
                ))
            case None => ()
        }
    }
    let structName = decl.identifier
    return quote(
        $(decl)
        extend $(structName) { $(getters) }
    )
}
// Usage: @makeGetters struct Point { public let x: Int64; public let y: Int64 }
