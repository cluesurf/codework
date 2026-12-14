//> using dep dev.zio::zio:2.1.14
import zio.*
import zio.stm.{STM, TRef}

def atomicTransfer(initialSavings: Int, initialChecking: Int, amount: Int): UIO[(Int, Int)] =
  for
    savings <- TRef.makeCommit(initialSavings)
    checking <- TRef.makeCommit(initialChecking)
    transfer = STM.atomically {
      for
        from <- savings.get
        _ <- STM.check(from >= amount)
        _ <- savings.update(_ - amount)
        _ <- checking.update(_ + amount)
      yield ()
    }
    observe = STM.atomically(savings.get.zip(checking.get))
    _ <- transfer.zipPar(observe)
    finalBalances <- observe
  yield finalBalances

object Main extends ZIOAppDefault:
  def run = atomicTransfer(100, 50, 30).debug
