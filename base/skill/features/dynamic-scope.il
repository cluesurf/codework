; Standard SKILL (.il) resolves let bindings dynamically from caller frame
scale = 2

procedure(scaled(value)
  value * scale
)

procedure(withScaleTen(value)
  let(((scale 10))
    scaled(value)
  )
)

printf("top=%d inner=%d\n" scaled(4) withScaleTen(4))
