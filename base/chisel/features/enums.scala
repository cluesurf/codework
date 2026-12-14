import chisel3._
import chisel3.util.MuxLookup

object TrafficLight extends ChiselEnum {
  val Red, Yellow, Green = Value
}

def nextLight(light: TrafficLight.Type): TrafficLight.Type =
  MuxLookup(light, TrafficLight.Red)(Seq(
    TrafficLight.Red    -> TrafficLight.Green,
    TrafficLight.Green  -> TrafficLight.Yellow,
    TrafficLight.Yellow -> TrafficLight.Red
  ))
