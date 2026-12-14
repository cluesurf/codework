type rec expression =
  | Number(float)
  | Variable(string)
  | Negate(expression)
  | Binary(string, expression, expression)
  | Let(string, expression, expression)
  | Call(string, array<expression>)

let isIdentifier = (token: string): bool => %re("/^[A-Za-z_][A-Za-z0-9_]*$/")->RegExp.test(token)
let isNumber = (token: string): bool => %re("/^-?\d+(?:\.\d+)?$/")->RegExp.test(token)

let tokenize = (source: string): array<string> => {
  let tokens = []
  let length = String.length(source)
  let index = ref(0)
  while index.contents < length {
    let ch = source->String.charAt(index.contents)
    if ch == " " || ch == "\t" || ch == "\r" || ch == "\n" {
      index := index.contents + 1
    } else if ch == "(" || ch == ")" {
      tokens->Array.push(ch)
      index := index.contents + 1
    } else {
      let end = ref(index.contents)
      while (
        end.contents < length &&
        source->String.charAt(end.contents) != " " &&
        source->String.charAt(end.contents) != "\t" &&
        source->String.charAt(end.contents) != "\r" &&
        source->String.charAt(end.contents) != "\n" &&
        source->String.charAt(end.contents) != "(" &&
        source->String.charAt(end.contents) != ")"
      ) {
        end := end.contents + 1
      }
      tokens->Array.push(source->String.slice(~start=index.contents, ~end=end.contents))
      index := end.contents
    }
  }
  tokens
}

let rec parseExpression = (tokens: array<string>, start: int): result<(expression, int), string> => {
  switch tokens->Array.get(start) {
  | None => Error("syntax_error")
  | Some(")") => Error("syntax_error")
  | Some("(") =>
    switch tokens->Array.get(start + 1) {
    | None | Some(")") => Error("syntax_error")
    | Some("let") =>
      switch tokens->Array.get(start + 2) {
      | Some(name) if isIdentifier(name) =>
        switch parseExpression(tokens, start + 3) {
        | Error(err) => Error(err)
        | Ok(valueExpr, afterValue) =>
          switch parseExpression(tokens, afterValue) {
          | Error(err) => Error(err)
          | Ok(bodyExpr, afterBody) =>
            if tokens->Array.get(afterBody) == Some(")") {
              Ok(Let(name, valueExpr, bodyExpr), afterBody + 1)
            } else {
              Error("syntax_error")
            }
          }
        }
      | _ => Error("syntax_error")
      }
    | Some("call") =>
      switch tokens->Array.get(start + 2) {
      | Some(name) if isIdentifier(name) =>
        let arguments = []
        let cursor = ref(start + 3)
        let failure = ref(None)
        while (
          failure.contents == None &&
          cursor.contents < Array.length(tokens) &&
          tokens->Array.get(cursor.contents) != Some(")")
        ) {
          switch parseExpression(tokens, cursor.contents) {
          | Error(err) => failure := Some(err)
          | Ok(argument, nextCursor) =>
            arguments->Array.push(argument)
            cursor := nextCursor
          }
        }
        switch failure.contents {
        | Some(err) => Error(err)
        | None =>
          if tokens->Array.get(cursor.contents) == Some(")") {
            Ok(Call(name, arguments), cursor.contents + 1)
          } else {
            Error("syntax_error")
          }
        }
      | _ => Error("syntax_error")
      }
    | Some(("neg" | "+" | "-" | "*" | "/") as operator) =>
      let arguments = []
      let cursor = ref(start + 2)
      let failure = ref(None)
      while (
        failure.contents == None &&
        cursor.contents < Array.length(tokens) &&
        tokens->Array.get(cursor.contents) != Some(")")
      ) {
        switch parseExpression(tokens, cursor.contents) {
        | Error(err) => failure := Some(err)
        | Ok(argument, nextCursor) =>
          arguments->Array.push(argument)
          cursor := nextCursor
        }
      }
      switch failure.contents {
      | Some(err) => Error(err)
      | None =>
        if tokens->Array.get(cursor.contents) != Some(")") {
          Error("syntax_error")
        } else if operator == "neg" {
          if Array.length(arguments) != 1 {
            Error("arity_mismatch")
          } else {
            Ok(Negate(arguments->Array.getUnsafe(0)), cursor.contents + 1)
          }
        } else if Array.length(arguments) != 2 {
          Error("arity_mismatch")
        } else {
          Ok(
            Binary(operator, arguments->Array.getUnsafe(0), arguments->Array.getUnsafe(1)),
            cursor.contents + 1,
          )
        }
      }
    | Some(_) => Error("syntax_error")
    }
  | Some(atom) =>
    if isNumber(atom) {
      switch Float.fromString(atom) {
      | Some(value) => Ok(Number(value), start + 1)
      | None => Error("syntax_error")
      }
    } else if isIdentifier(atom) {
      Ok(Variable(atom), start + 1)
    } else {
      Error("syntax_error")
    }
  }
}

let rec evalNode = (node: expression, environment: Map.t<string, float>): result<float, string> =>
  switch node {
  | Number(value) => Ok(value)
  | Variable(name) =>
    switch environment->Map.get(name) {
    | Some(value) => Ok(value)
    | None => Error("unbound_variable")
    }
  | Negate(inner) => evalNode(inner, environment)->Result.map(value => -.value)
  | Binary(operator, left, right) =>
    switch (evalNode(left, environment), evalNode(right, environment)) {
    | (Error(err), _) | (_, Error(err)) => Error(err)
    | (Ok(leftValue), Ok(rightValue)) =>
      let computed = switch operator {
      | "+" => Ok(leftValue +. rightValue)
      | "-" => Ok(leftValue -. rightValue)
      | "*" => Ok(leftValue *. rightValue)
      | "/" =>
        if rightValue == 0.0 {
          Error("division_by_zero")
        } else {
          Ok(leftValue /. rightValue)
        }
      | _ => Error("syntax_error")
      }
      switch computed {
      | Ok(value) if Float.isFinite(value) => Ok(value)
      | Ok(_) => Error("division_by_zero")
      | Error(err) => Error(err)
      }
    }
  | Let(name, valueExpr, bodyExpr) =>
    switch evalNode(valueExpr, environment) {
    | Error(err) => Error(err)
    | Ok(boundValue) =>
      let nextEnvironment = Map.fromArray(environment->Map.entries->Iterator.toArray)
      nextEnvironment->Map.set(name, boundValue)
      evalNode(bodyExpr, nextEnvironment)
    }
  | Call(name, arguments) =>
    let evaluated = []
    let failure = ref(None)
    arguments->Array.forEach(argument =>
      if failure.contents == None {
        switch evalNode(argument, environment) {
        | Ok(value) => evaluated->Array.push(value)
        | Error(err) => failure := Some(err)
        }
      }
    )
    switch failure.contents {
    | Some(err) => Error(err)
    | None =>
      let result = switch name {
      | "abs" =>
        Array.length(evaluated) == 1
          ? Ok(Math.abs(evaluated->Array.getUnsafe(0)))
          : Error("arity_mismatch")
      | "min" =>
        Array.length(evaluated) == 2
          ? Ok(Math.min(evaluated->Array.getUnsafe(0), evaluated->Array.getUnsafe(1)))
          : Error("arity_mismatch")
      | "max" =>
        Array.length(evaluated) == 2
          ? Ok(Math.max(evaluated->Array.getUnsafe(0), evaluated->Array.getUnsafe(1)))
          : Error("arity_mismatch")
      | "pow" =>
        Array.length(evaluated) == 2
          ? Ok(Math.pow(evaluated->Array.getUnsafe(0), ~exp=evaluated->Array.getUnsafe(1)))
          : Error("arity_mismatch")
      | "clamp" =>
        Array.length(evaluated) == 3
          ? Ok(
              Math.min(
                Math.max(evaluated->Array.getUnsafe(0), evaluated->Array.getUnsafe(1)),
                evaluated->Array.getUnsafe(2),
              ),
            )
          : Error("arity_mismatch")
      | _ => Error("unknown_function")
      }
      switch result {
      | Ok(value) if Float.isFinite(value) => Ok(value)
      | Ok(_) => Error("division_by_zero")
      | Error(err) => Error(err)
      }
    }
  }

let evaluateLine = (line: string): result<float, string> => {
  let tokens = tokenize(line)
  switch parseExpression(tokens, 0) {
  | Error(err) => Error(err)
  | Ok(expression, endPosition) =>
    if endPosition != Array.length(tokens) {
      Error("syntax_error")
    } else {
      evalNode(expression, Map.make())
    }
  }
}
