trait Codec:
  def encode(value: Int): String

object DecCodec extends Codec:
  def encode(value: Int): String = value.toString

object HexCodec extends Codec:
  def encode(value: Int): String = value.toHexString

def runCodec(useHex: Boolean, value: Int): String =
  val codec: Codec = if useHex then HexCodec else DecCodec
  codec.encode(value)

@main def run(): Unit =
  println(runCodec(false, 255))
  println(runCodec(true, 255))
