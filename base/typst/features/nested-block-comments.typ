#let active-value() = {
  /* Outer disabled block
     /* Inner disabled expression:
        let obsolete = 99
     */
     still commented out cleanly
  */
  42
}

#assert.eq(active-value(), 42)
