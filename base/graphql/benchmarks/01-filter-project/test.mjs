import { readFileSync } from "node:fs";
import { buildSchema, graphql } from "graphql";

const schema = buildSchema(`
  enum ResultStatus {
    pass
    fail
  }

  type BenchmarkResult {
    language: String!
    benchmark: String!
    status: ResultStatus!
    medianMicroseconds: Int!
  }

  type Query {
    benchmarkResults(status: ResultStatus!, maximumMicroseconds: Int!): [BenchmarkResult!]!
  }
`);

const records = [
  { language: "rust", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 12400 },
  { language: "c", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 9800 },
  { language: "go", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 24100 },
  { language: "python", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 84200 },
  { language: "zig", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 50000 },
  { language: "ruby", benchmark: "02-prime-sieve", status: "fail", medianMicroseconds: 15000 },
  { language: "term", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 18900 },
];

const resolverValue = {
  benchmarkResults({ status, maximumMicroseconds }) {
    return records
      .filter(
        (record) =>
          record.status === status && record.medianMicroseconds < maximumMicroseconds,
      )
      .sort(
        (left, right) =>
          left.medianMicroseconds - right.medianMicroseconds ||
          (left.language < right.language ? -1 : left.language > right.language ? 1 : 0) ||
          (left.benchmark < right.benchmark ? -1 : left.benchmark > right.benchmark ? 1 : 0),
      );
  },
};

const querySource = readFileSync(process.argv[2], "utf8");
const execution = await graphql({
  schema,
  source: querySource,
  rootValue: resolverValue,
  variableValues: { status: "pass", maximumMicroseconds: 50000 },
});

if (execution.errors && execution.errors.length > 0) {
  throw new Error(execution.errors.map((error) => error.message).join("\n"));
}

process.stdout.write(`${JSON.stringify(execution.data.benchmarkResults)}\n`);
