import { existsSync, readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { pathToFileURL } from "node:url";

async function loadGraphql() {
  try {
    return await import("graphql");
  } catch {
    const nodePrefix = dirname(dirname(process.execPath));
    const candidates = [
      join(nodePrefix, "lib/node_modules/graphql/index.mjs"),
      "/usr/local/lib/node_modules/graphql/index.mjs",
      "/usr/lib/node_modules/graphql/index.mjs",
      "/opt/toolchains/graphql/node_modules/graphql/index.mjs",
      "/opt/homebrew/lib/node_modules/graphql/index.mjs",
    ];
    for (const candidate of candidates) {
      if (existsSync(candidate)) {
        return await import(pathToFileURL(candidate).href);
      }
    }
    throw new Error("Could not resolve graphql package; install with npm install -g graphql");
  }
}

const { buildSchema, graphql } = await loadGraphql();

const schema = buildSchema(`
  enum ResultStatus {
    pass
    fail
  }

  type LanguageSummary {
    language: String!
    passCount: Int!
    averageMicroseconds: Float!
    medianMicroseconds: Float!
  }

  type Query {
    languageSummaries(status: ResultStatus!): [LanguageSummary!]!
  }
`);

const records = [
  { language: "rust", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 10000 },
  { language: "rust", benchmark: "04-word-frequency", status: "pass", medianMicroseconds: 20000 },
  { language: "rust", benchmark: "05-matrix-multiplication", status: "pass", medianMicroseconds: 30000 },
  { language: "c", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 8000 },
  { language: "c", benchmark: "04-word-frequency", status: "pass", medianMicroseconds: 16000 },
  { language: "go", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 15000 },
  { language: "go", benchmark: "04-word-frequency", status: "pass", medianMicroseconds: 25000 },
  { language: "go", benchmark: "05-matrix-multiplication", status: "fail", medianMicroseconds: 5000 },
  { language: "python", benchmark: "02-prime-sieve", status: "pass", medianMicroseconds: 60000 },
  { language: "python", benchmark: "04-word-frequency", status: "pass", medianMicroseconds: 90000 },
  { language: "python", benchmark: "05-matrix-multiplication", status: "pass", medianMicroseconds: 120000 },
];

function computeMedian(values) {
  const sorted = [...values].sort((left, right) => left - right);
  const middle = Math.floor(sorted.length / 2);
  return sorted.length % 2 === 1
    ? sorted[middle]
    : (sorted[middle - 1] + sorted[middle]) / 2;
}

const resolverValue = {
  languageSummaries({ status }) {
    const grouped = new Map();
    for (const record of records) {
      if (record.status !== status) {
        continue;
      }
      const list = grouped.get(record.language) ?? [];
      list.push(record.medianMicroseconds);
      grouped.set(record.language, list);
    }

    return Array.from(grouped.entries())
      .map(([language, values]) => ({
        language,
        passCount: values.length,
        averageMicroseconds: values.reduce((total, value) => total + value, 0) / values.length,
        medianMicroseconds: computeMedian(values),
      }))
      .sort(
        (left, right) =>
          left.averageMicroseconds - right.averageMicroseconds ||
          (left.language < right.language ? -1 : left.language > right.language ? 1 : 0),
      );
  },
};

const querySource = readFileSync(process.argv[2], "utf8");
const execution = await graphql({
  schema,
  source: querySource,
  rootValue: resolverValue,
  variableValues: { status: "pass" },
});

if (execution.errors && execution.errors.length > 0) {
  throw new Error(execution.errors.map((error) => error.message).join("\n"));
}

process.stdout.write(`${JSON.stringify(execution.data.languageSummaries)}\n`);
