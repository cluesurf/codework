import gleam/int
import gleam/io
import gleam/list
import gleam/result

type Charlist
type AtomicsRef
type ErlangTerm

@external(erlang, "init", "get_plain_arguments")
fn raw_args() -> List(Charlist)

@external(erlang, "unicode", "characters_to_binary")
fn charlist_to_string(chars: Charlist) -> String

@external(erlang, "atomics", "new")
fn atomics_new(size: Int, options: List(ErlangTerm)) -> AtomicsRef

@external(erlang, "atomics", "get")
fn atomics_get(ref: AtomicsRef, index: Int) -> Int

@external(erlang, "atomics", "put")
fn atomics_put(ref: AtomicsRef, index: Int, value: Int) -> ErlangTerm

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
}

fn mark_multiples(ref: AtomicsRef, multiple: Int, step: Int, limit: Int) -> Nil {
  case multiple <= limit {
    False -> Nil
    True -> {
      let _ = atomics_put(ref, multiple + 1, 1)
      mark_multiples(ref, multiple + step, step, limit)
    }
  }
}

fn sieve(ref: AtomicsRef, p: Int, limit: Int) -> Nil {
  case p * p <= limit {
    False -> Nil
    True -> {
      case atomics_get(ref, p + 1) == 0 {
        True -> mark_multiples(ref, p * p, p, limit)
        False -> Nil
      }
      sieve(ref, p + 1, limit)
    }
  }
}

fn summarize(
  ref: AtomicsRef,
  index: Int,
  limit: Int,
  count: Int,
  last_prime: Int,
  sum: Int,
) -> #(Int, Int, Int) {
  case index > limit {
    True -> #(count, last_prime, sum)
    False ->
      case atomics_get(ref, index + 1) == 0 {
        True ->
          summarize(ref, index + 1, limit, count + 1, index, sum + index)
        False ->
          summarize(ref, index + 1, limit, count, last_prime, sum)
      }
  }
}

pub fn main() -> Nil {
  let limit = case cli_args() {
    [first, ..] -> result.unwrap(int.parse(first), 1_000_000)
    [] -> 1_000_000
  }

  case limit < 2 {
    True -> io.println("0 0 0")
    False -> {
      let composites = atomics_new(limit + 1, [])
      let _ = atomics_put(composites, 1, 1)
      let _ = atomics_put(composites, 2, 1)
      sieve(composites, 2, limit)
      let #(count, last_prime, sum) = summarize(composites, 2, limit, 0, 0, 0)
      io.println(
        int.to_string(count)
        <> " "
        <> int.to_string(last_prime)
        <> " "
        <> int.to_string(sum),
      )
    }
  }
}
