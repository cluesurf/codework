import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}
import java.util.Locale
import scala.collection.mutable.ArrayBuffer

object Main {
  private final class EvalException(val code: String) extends RuntimeException(code)

  private sealed trait Expr
  private final case class NumExpr(value: Double) extends Expr
  private final case class VarExpr(name: String) extends Expr
  private final case class NegExpr(expr: Expr) extends Expr
  private final case class BinExpr(op: String, left: Expr, right: Expr) extends Expr
  private final case class LetExpr(name: String, value: Expr, body: Expr) extends Expr
  private final case class CallExpr(name: String, args: Vector[Expr]) extends Expr

  private def tokenize(line: String): Vector[String] = {
    val tokens = ArrayBuffer.empty[String]
    var i = 0
    val len = line.length
    while (i < len) {
      val ch = line.charAt(i)
      if (Character.isWhitespace(ch)) {
        i += 1
      } else if (ch == '(' || ch == ')') {
        tokens += ch.toString
        i += 1
      } else {
        val start = i
        while (i < len && !Character.isWhitespace(line.charAt(i)) && line.charAt(i) != '(' && line.charAt(i) != ')') {
          i += 1
        }
        tokens += line.substring(start, i)
      }
    }
    tokens.toVector
  }

  private def isIdent(token: String): Boolean = {
    if (token.isEmpty) return false
    val c0 = token.charAt(0)
    if (!((c0 >= 'A' && c0 <= 'Z') || (c0 >= 'a' && c0 <= 'z') || c0 == '_')) return false
    var i = 1
    while (i < token.length) {
      val c = token.charAt(i)
      if (!((c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_')) {
        return false
      }
      i += 1
    }
    true
  }

  private def isNumberToken(token: String): Boolean = {
    val len = token.length
    if (len == 0) return false
    var i = 0
    if (token.charAt(i) == '-') {
      i += 1
      if (i >= len) return false
    }
    val intStart = i
    while (i < len && token.charAt(i) >= '0' && token.charAt(i) <= '9') i += 1
    if (i == intStart) return false
    if (i == len) return true
    if (token.charAt(i) != '.') return false
    i += 1
    val fracStart = i
    while (i < len && token.charAt(i) >= '0' && token.charAt(i) <= '9') i += 1
    i > fracStart && i == len
  }

  private final class Parser(tokens: Vector[String]) {
    private var pos = 0

    def parseLine(): Expr = {
      val expr = parseExpr()
      if (pos != tokens.length) throw new EvalException("syntax_error")
      expr
    }

    private def parseExpr(): Expr = {
      if (pos >= tokens.length) throw new EvalException("syntax_error")
      val tok = tokens(pos)
      pos += 1
      if (tok == ")") throw new EvalException("syntax_error")
      if (tok != "(") {
        if (isNumberToken(tok)) return NumExpr(tok.toDouble)
        if (isIdent(tok)) return VarExpr(tok)
        throw new EvalException("syntax_error")
      }

      if (pos >= tokens.length || tokens(pos) == ")") throw new EvalException("syntax_error")
      val head = tokens(pos)
      pos += 1

      if (head == "let") {
        if (pos >= tokens.length) throw new EvalException("syntax_error")
        val name = tokens(pos)
        pos += 1
        if (!isIdent(name)) throw new EvalException("syntax_error")
        val valueExpr = parseExpr()
        val bodyExpr = parseExpr()
        if (pos >= tokens.length || tokens(pos) != ")") throw new EvalException("syntax_error")
        pos += 1
        return LetExpr(name, valueExpr, bodyExpr)
      }

      if (head == "call") {
        if (pos >= tokens.length) throw new EvalException("syntax_error")
        val name = tokens(pos)
        pos += 1
        if (!isIdent(name)) throw new EvalException("syntax_error")
        val args = ArrayBuffer.empty[Expr]
        while (pos < tokens.length && tokens(pos) != ")") {
          args += parseExpr()
        }
        if (pos >= tokens.length || tokens(pos) != ")") throw new EvalException("syntax_error")
        pos += 1
        return CallExpr(name, args.toVector)
      }

      if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
        val args = ArrayBuffer.empty[Expr]
        while (pos < tokens.length && tokens(pos) != ")") {
          args += parseExpr()
        }
        if (pos >= tokens.length || tokens(pos) != ")") throw new EvalException("syntax_error")
        pos += 1
        if (head == "neg") {
          if (args.length != 1) throw new EvalException("arity_mismatch")
          return NegExpr(args(0))
        }
        if (args.length != 2) throw new EvalException("arity_mismatch")
        return BinExpr(head, args(0), args(1))
      }

      throw new EvalException("syntax_error")
    }
  }

  private def evalExpr(expr: Expr, env: Map[String, Double]): Double = {
    expr match {
      case NumExpr(value) => value
      case VarExpr(name) =>
        env.getOrElse(name, throw new EvalException("unbound_variable"))
      case NegExpr(inner) =>
        -evalExpr(inner, env)
      case BinExpr(op, left, right) =>
        val l = evalExpr(left, env)
        val r = evalExpr(right, env)
        val out = op match {
          case "+" => l + r
          case "-" => l - r
          case "*" => l * r
          case "/" =>
            if (r == 0.0) throw new EvalException("division_by_zero")
            l / r
          case _ => throw new EvalException("syntax_error")
        }
        if (!java.lang.Double.isFinite(out)) throw new EvalException("division_by_zero")
        out
      case LetExpr(name, valueExpr, bodyExpr) =>
        val value = evalExpr(valueExpr, env)
        evalExpr(bodyExpr, env.updated(name, value))
      case CallExpr(name, args) =>
        val expectedArity = name match {
          case "abs" => 1
          case "min" | "max" | "pow" => 2
          case "clamp" => 3
          case _ => throw new EvalException("unknown_function")
        }
        if (args.length != expectedArity) throw new EvalException("arity_mismatch")
        val vals = args.map(arg => evalExpr(arg, env))
        val out = name match {
          case "abs" => math.abs(vals(0))
          case "min" => math.min(vals(0), vals(1))
          case "max" => math.max(vals(0), vals(1))
          case "pow" => math.pow(vals(0), vals(1))
          case "clamp" => math.min(math.max(vals(0), vals(1)), vals(2))
          case _ => throw new EvalException("unknown_function")
        }
        if (!java.lang.Double.isFinite(out)) throw new EvalException("division_by_zero")
        out
    }
  }

  def main(args: Array[String]): Unit = {
    if (args.isEmpty) {
      System.err.println("Usage: Main <input_file>")
      System.exit(1)
    }

    val lines = Files.readAllLines(Path.of(args(0)), StandardCharsets.UTF_8)
    val sb = new java.lang.StringBuilder()
    var first = true

    val iter = lines.iterator()
    while (iter.hasNext) {
      val line = iter.next().trim
      if (line.nonEmpty && !line.startsWith("#")) {
        if (!first) sb.append('\n')
        first = false
        try {
          val expr = new Parser(tokenize(line)).parseLine()
          val value = evalExpr(expr, Map.empty)
          val normalized = if (math.abs(value) < 1e-12) 0.0 else value
          sb.append("ok ").append(String.format(Locale.US, "%.6f", Double.box(normalized)))
        } catch {
          case e: EvalException =>
            sb.append("error ").append(e.code)
          case _: Exception =>
            sb.append("error syntax_error")
        }
      }
    }

    println(sb.toString)
  }
}
