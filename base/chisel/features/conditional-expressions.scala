import chisel3._

def temperatureTier(temp: Int): String = {
  val tier = if (temp >= 30) "hot" else if (temp >= 15) "mild" else "cold"
  tier
}
