case class Lens[S, A](get: S => A, set: (A, S) => S):
  def andThen[B](next: Lens[A, B]): Lens[S, B] =
    Lens(s => next.get(get(s)), (b, s) => set(next.set(b, get(s)), s))

case class Address(zipCode: String)
case class Company(address: Address)

val addressLens = Lens[Company, Address](_.address, (addr, c) => c.copy(address = addr))
val zipCodeLens = Lens[Address, String](_.zipCode, (zip, a) => a.copy(zipCode = zip))
val companyAddressZip = addressLens.andThen(zipCodeLens)

@main def run(): Unit =
  val company = Company(Address("94704"))
  val moved = companyAddressZip.set("94720", company)
  println(s"${companyAddressZip.get(company)} -> ${companyAddressZip.get(moved)}")
