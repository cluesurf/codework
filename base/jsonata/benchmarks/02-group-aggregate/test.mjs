import { readFileSync } from "node:fs";
import jsonata from "jsonata";

const fixture = {
  results: [
    { language: "rust", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 10000 },
    { language: "rust", benchmark: "04-word-frequency", status: "pass", median_microseconds: 20000 },
    { language: "rust", benchmark: "05-matrix-multiplication", status: "pass", median_microseconds: 30000 },
    { language: "c", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 8000 },
    { language: "c", benchmark: "04-word-frequency", status: "pass", median_microseconds: 16000 },
    { language: "go", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 15000 },
    { language: "go", benchmark: "04-word-frequency", status: "pass", median_microseconds: 25000 },
    { language: "go", benchmark: "05-matrix-multiplication", status: "fail", median_microseconds: 5000 },
    { language: "python", benchmark: "02-prime-sieve", status: "pass", median_microseconds: 60000 },
    { language: "python", benchmark: "04-word-frequency", status: "pass", median_microseconds: 90000 },
    { language: "python", benchmark: "05-matrix-multiplication", status: "pass", median_microseconds: 120000 },
  ],
};

const expressionSource = readFileSync(process.argv[2], "utf8");
const expression = jsonata(expressionSource);
const output = await expression.evaluate(fixture);
process.stdout.write(`${JSON.stringify(output)}\n`);
