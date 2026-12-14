//> using dep com.softwaremill.ox::core:1.0.0
import ox.{fork, supervised}

def scopedSum(): Int =
  supervised {
    val left = fork(2 * 21)
    val right = fork(1 + 1)
    left.join() + right.join()
  }

@main def run(): Unit =
  println(scopedSum())
