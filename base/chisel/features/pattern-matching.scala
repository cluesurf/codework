import chisel3._

def classifyScore(score: Int): String = score match {
  case 100                  => "perfect"
  case s if s >= 80 && s <= 99 => "strong"
  case s if s >= 60 && s <= 79 => "passing"
  case _                    => "retry"
}
