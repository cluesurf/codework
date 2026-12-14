// Conditional if / else if / else statement blocks inside a module
module record_sign(n, log = []) {
  if (n > 0) {
    echo(concat(log, ["pos"]));
  } else if (n == 0) {
    echo(concat(log, ["zero"]));
  } else {
    echo(concat(log, ["neg"]));
  }
}

record_sign(5);
record_sign(0);
record_sign(-2);
