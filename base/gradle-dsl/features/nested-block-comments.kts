fun activeValue(): Int {
    /* Outer block comment wrapping a disabled alternative:
       /* Inner block comment: val disabled = 99 */
       still inside the outer comment */
    return 42
}

println(activeValue())
