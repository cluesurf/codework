#let themes = (
  light: (
    surface: rgb("#ffffff"),
    subtle: rgb("#f4f4f5"),
    ink: rgb("#18181b"),
    muted: rgb("#52525b"),
    pass-background: rgb("#d1fae5"),
    pass-ink: rgb("#065f46"),
    fail-background: rgb("#ffe4e6"),
    fail-ink: rgb("#9f1239"),
    empty-background: rgb("#e4e4e7"),
    empty-ink: rgb("#3f3f46"),
  ),
  dark: (
    surface: rgb("#09090b"),
    subtle: rgb("#18181b"),
    ink: rgb("#fafafa"),
    muted: rgb("#a1a1aa"),
    pass-background: rgb("#064e3b"),
    pass-ink: rgb("#a7f3d0"),
    fail-background: rgb("#881337"),
    fail-ink: rgb("#fecdd3"),
    empty-background: rgb("#27272a"),
    empty-ink: rgb("#d4d4d8"),
  ),
)

#let status-badge(status, palette) = {
  let background = if status == "pass" {
    palette.pass-background
  } else if status == "fail" {
    palette.fail-background
  } else {
    palette.empty-background
  }
  let foreground = if status == "pass" {
    palette.pass-ink
  } else if status == "fail" {
    palette.fail-ink
  } else {
    palette.empty-ink
  }
  box(
    fill: background,
    inset: (x: 6pt, y: 2pt),
    radius: 3pt,
    text(fill: foreground, weight: "semibold", size: 9pt, status),
  )
}

#let benchmark-run-list(runs, theme-name: "light") = {
  let palette = themes.at(theme-name)
  block(
    width: 100%,
    fill: palette.surface,
    inset: 12pt,
    radius: 4pt,
    {
      set text(fill: palette.ink)
      if runs.len() == 0 [
        #text(fill: palette.muted)[No benchmark runs recorded]
        #h(6pt)
        #status-badge("empty", palette)
      ] else [
        #for run in runs [
          #block(
            width: 100%,
            fill: palette.subtle,
            inset: 6pt,
            radius: 3pt,
            [
              *#run.language* (#run.median-microseconds us)
              #h(1fr)
              #status-badge(run.status, palette)
            ],
          )
        ]
      ]
    },
  )
}

= Populated Runs (Light)
#benchmark-run-list(
  (
    (language: "Rust", median-microseconds: "3,369", status: "pass"),
    (language: "Python", median-microseconds: "84,210", status: "fail"),
  ),
  theme-name: "light",
)

= Empty Runs (Dark)
#benchmark-run-list((), theme-name: "dark")
