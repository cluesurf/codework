trait Functor[F[_]]:
  def map[A, B](fa: F[A])(fn: A => B): F[B]

given Functor[Option] with
  def map[A, B](fa: Option[A])(fn: A => B): Option[B] = fa.map(fn)

def incrementInside[F[_]](fa: F[Int])(using functor: Functor[F]): F[Int] =
  functor.map(fa)(_ + 1)

@main def run(): Unit =
  println(incrementInside(Some(4)))
