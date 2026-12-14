trait val Summarizable
  fun summary(): String

class val Article is Summarizable
  let title: String

  new val create(title': String) =>
    title = title'

  fun summary(): String =>
    "Article: " + title

primitive Catalog
  fun print_summary[T: Summarizable val](item: T): String =>
    item.summary()

actor Main
  new create(env: Env) =>
    env.out.print(Catalog.print_summary[Article](Article("Notes"))) // Article: Notes
