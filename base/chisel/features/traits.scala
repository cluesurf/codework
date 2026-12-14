import chisel3._

trait Summarizable {
  def summary(): String
}

case class Article(title: String) extends Summarizable {
  def summary(): String = s"Article: $title"
}

def render[A <: Summarizable](item: A): String = item.summary()
