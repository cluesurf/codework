import python
import semmle.python.dataflow.new.TaintTracking

module ShellTaintConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node src) {
    src.asExpr().(Name).getId() = "user_arg"
  }
  predicate isSink(DataFlow::Node sink) {
    exists(Call c | c.getFunc().(Name).getId() = "exec_shell" and sink.asExpr() = c.getArg(0))
  }
  predicate isBarrier(DataFlow::Node node) {
    exists(Call c | c.getFunc().(Name).getId() = "allow_alnum" and node.asExpr() = c)
  }
}

module ShellFlow = TaintTracking::Global<ShellTaintConfig>;

from DataFlow::Node src, DataFlow::Node sink
where ShellFlow::flow(src, sink)
select sink, "Tainted user_arg flows to exec_shell from $@.", src, "source"
