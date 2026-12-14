import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import java.util.Locale
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min
import kotlin.math.pow
import kotlin.system.exitProcess

class EvalException(val tag: String) : RuntimeException(tag)

sealed interface Expr {
    data class Num(val value: Double) : Expr
    data class Var(val name: String) : Expr
    data class Neg(val expr: Expr) : Expr
    data class Bin(val op: String, val left: Expr, val right: Expr) : Expr
    data class Let(val name: String, val value: Expr, val body: Expr) : Expr
    data class Call(val name: String, val args: List<Expr>) : Expr
}

fun tokenize(line: String): List<String> {
    val tokens = ArrayList<String>()
    var i = 0
    val len = line.length
    while (i < len) {
        val ch = line[i]
        if (ch.isWhitespace()) {
            i++
            continue
        }
        if (ch == '(' || ch == ')') {
            tokens.add(ch.toString())
            i++
            continue
        }
        val start = i
        while (i < len && !line[i].isWhitespace() && line[i] != '(' && line[i] != ')') {
            i++
        }
        tokens.add(line.substring(start, i))
    }
    return tokens
}

fun isIdent(token: String): Boolean {
    if (token.isEmpty()) return false
    val c0 = token[0]
    if (!(c0 in 'A'..'Z' || c0 in 'a'..'z' || c0 == '_')) return false
    for (i in 1 until token.length) {
        val c = token[i]
        if (!(c in 'A'..'Z' || c in 'a'..'z' || c in '0'..'9' || c == '_')) return false
    }
    return true
}

fun isNumberToken(token: String): Boolean {
    if (token.isEmpty()) return false
    var i = 0
    val len = token.length
    if (token[i] == '-') {
        i++
        if (i >= len) return false
    }
    val intStart = i
    while (i < len && token[i] in '0'..'9') i++
    if (i == intStart) return false
    if (i == len) return true
    if (token[i] != '.') return false
    i++
    val fracStart = i
    while (i < len && token[i] in '0'..'9') i++
    return i > fracStart && i == len
}

class Parser(private val tokens: List<String>) {
    private var pos = 0

    fun parseLine(): Expr {
        val expr = parseExpr()
        if (pos != tokens.size) throw EvalException("syntax_error")
        return expr
    }

    private fun parseExpr(): Expr {
        if (pos >= tokens.size) throw EvalException("syntax_error")
        val tok = tokens[pos++]
        if (tok == ")") throw EvalException("syntax_error")
        if (tok != "(") {
            if (isNumberToken(tok)) return Expr.Num(tok.toDouble())
            if (isIdent(tok)) return Expr.Var(tok)
            throw EvalException("syntax_error")
        }

        if (pos >= tokens.size || tokens[pos] == ")") throw EvalException("syntax_error")
        val head = tokens[pos++]

        if (head == "let") {
            if (pos >= tokens.size) throw EvalException("syntax_error")
            val name = tokens[pos++]
            if (!isIdent(name)) throw EvalException("syntax_error")
            val valueExpr = parseExpr()
            val bodyExpr = parseExpr()
            if (pos >= tokens.size || tokens[pos++] != ")") throw EvalException("syntax_error")
            return Expr.Let(name, valueExpr, bodyExpr)
        }

        if (head == "call") {
            if (pos >= tokens.size) throw EvalException("syntax_error")
            val name = tokens[pos++]
            if (!isIdent(name)) throw EvalException("syntax_error")
            val args = ArrayList<Expr>()
            while (pos < tokens.size && tokens[pos] != ")") {
                args.add(parseExpr())
            }
            if (pos >= tokens.size || tokens[pos++] != ")") throw EvalException("syntax_error")
            return Expr.Call(name, args)
        }

        if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
            val args = ArrayList<Expr>()
            while (pos < tokens.size && tokens[pos] != ")") {
                args.add(parseExpr())
            }
            if (pos >= tokens.size || tokens[pos++] != ")") throw EvalException("syntax_error")
            if (head == "neg") {
                if (args.size != 1) throw EvalException("arity_mismatch")
                return Expr.Neg(args[0])
            }
            if (args.size != 2) throw EvalException("arity_mismatch")
            return Expr.Bin(head, args[0], args[1])
        }

        throw EvalException("syntax_error")
    }
}

fun evalExpr(expr: Expr, env: Map<String, Double>): Double {
    return when (expr) {
        is Expr.Num -> expr.value
        is Expr.Var -> env[expr.name] ?: throw EvalException("unbound_variable")
        is Expr.Neg -> -evalExpr(expr.expr, env)
        is Expr.Bin -> {
            val l = evalExpr(expr.left, env)
            val r = evalExpr(expr.right, env)
            val out = when (expr.op) {
                "+" -> l + r
                "-" -> l - r
                "*" -> l * r
                "/" -> {
                    if (r == 0.0) throw EvalException("division_by_zero")
                    l / r
                }
                else -> throw EvalException("syntax_error")
            }
            if (!out.isFinite()) throw EvalException("division_by_zero")
            out
        }
        is Expr.Let -> {
            val value = evalExpr(expr.value, env)
            val child = HashMap(env)
            child[expr.name] = value
            evalExpr(expr.body, child)
        }
        is Expr.Call -> {
            val expectedArity = when (expr.name) {
                "abs" -> 1
                "min", "max", "pow" -> 2
                "clamp" -> 3
                else -> throw EvalException("unknown_function")
            }
            if (expr.args.size != expectedArity) throw EvalException("arity_mismatch")
            val vals = DoubleArray(expr.args.size) { idx -> evalExpr(expr.args[idx], env) }
            val out = when (expr.name) {
                "abs" -> abs(vals[0])
                "min" -> min(vals[0], vals[1])
                "max" -> max(vals[0], vals[1])
                "pow" -> vals[0].pow(vals[1])
                "clamp" -> min(max(vals[0], vals[1]), vals[2])
                else -> throw EvalException("unknown_function")
            }
            if (!out.isFinite()) throw EvalException("division_by_zero")
            out
        }
    }
}

fun main(args: Array<String>) {
    if (args.isEmpty()) {
        System.err.println("Usage: main <input_file>")
        exitProcess(1)
    }

    val lines = Files.readAllLines(Path.of(args[0]), StandardCharsets.UTF_8)
    val output = ArrayList<String>()

    for (raw in lines) {
        val line = raw.trim()
        if (line.isEmpty() || line.startsWith("#")) continue
        try {
            val expr = Parser(tokenize(line)).parseLine()
            val value = evalExpr(expr, emptyMap())
            val normalized = if (abs(value) < 1e-12) 0.0 else value
            output.add("ok ${String.format(Locale.US, "%.6f", normalized)}")
        } catch (e: EvalException) {
            output.add("error ${e.tag}")
        } catch (_: Exception) {
            output.add("error syntax_error")
        }
    }

    println(output.joinToString("\n"))
}
