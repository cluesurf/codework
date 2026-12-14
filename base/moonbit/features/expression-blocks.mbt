fn main {
  let area = {
    let width = 6
    let height = 7
    width * height
  }
  // `width` and `height` are out of scope here.
  println(area)
}
