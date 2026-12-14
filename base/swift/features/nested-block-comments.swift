func activeValue() -> Int {
    /* Outer comment wrapping disabled code:
       let disabled = 100
       /* Inner nested comment around an older fallback:
          return 0
       */
       return disabled
    */
    return 42
}

print(activeValue())
