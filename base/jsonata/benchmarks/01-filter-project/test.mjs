import { readFileSync } from "node:fs";
import jsonata from "jsonata";

const fixture = {
  results: [
    { language: "rust", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 12400 },
    { language: "c", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 9800 },
    { language: "go", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 24100 },
    { language: "python", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 84200 },
    { language: "zig", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 50000 },
    { language: "ruby", benchmark: "02-prime-sieve", status: "fail", median_microseconds: 15000 },
    { language: "term", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 18900 },
  ],
};

const expressionSource = readFileSync(process.argv[2], "utf8");
const expression = jsonata(expressionSource);
const output = await expression.evaluate(fixture);
process.stdout.write(`${JSON.stringify(output)}\n`);
