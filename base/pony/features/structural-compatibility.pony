interface val Labeled
  fun label(): String

class val Product
  let _label: String
  let price: U64

  new val create(label': String, price': U64) =>
    _label = label'
    price = price'

  fun label(): String => _label

primitive Printer
  fun print_label(item: Labeled): String =>
    "Label is " + item.label()

actor Main
  new create(env: Env) =>
    env.out.print(Printer.print_label(Product("Tea", 5))) // Label is Tea
