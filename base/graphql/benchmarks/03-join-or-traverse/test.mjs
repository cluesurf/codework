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
  type Machine {
    host: String!
    architecture: String!
    cpuCount: Int!
    operatingSystem: String!
  }

  type ReachableDependency {
    targetLanguage: String!
    minimumDepth: Int!
  }

  type LanguageNode {
    name: String!
    machine: Machine!
    reachableDependencies: [ReachableDependency!]!
  }

  type Query {
    language(name: String!): LanguageNode
  }
`);

const machinesById = new Map([
  ["m-arm64", { host: "host-arm64", architecture: "aarch64", cpuCount: 12, operatingSystem: "macos" }],
  ["m-x64", { host: "host-x64", architecture: "x86_64", cpuCount: 16, operatingSystem: "linux" }],
]);

const languageMachines = new Map([
  ["c", "m-arm64"],
  ["rust", "m-arm64"],
  ["term", "m-arm64"],
  ["go", "m-x64"],
]);

const dependencyEdges = [
  ["term", "rust"],
  ["term", "typescript"],
  ["rust", "llvm"],
  ["typescript", "node"],
  ["llvm", "libc"],
  ["node", "libc"],
  ["c", "libc"],
];

function computeReachable(startLanguage) {
  const distances = new Map();
  const queue = [[startLanguage, 0]];
  const visited = new Set([startLanguage]);

  while (queue.length > 0) {
    const [current, depth] = queue.shift();
    for (const [source, target] of dependencyEdges) {
      if (source === current && !visited.has(target)) {
        visited.add(target);
        distances.set(target, depth + 1);
        queue.push([target, depth + 1]);
      }
    }
  }

  return Array.from(distances.entries())
    .map(([targetLanguage, minimumDepth]) => ({ targetLanguage, minimumDepth }))
    .sort(
      (left, right) =>
        left.minimumDepth - right.minimumDepth ||
        (left.targetLanguage < right.targetLanguage ? -1 : left.targetLanguage > right.targetLanguage ? 1 : 0),
    );
}

const resolverValue = {
  language({ name }) {
    const machineId = languageMachines.get(name);
    if (!machineId) {
      return null;
    }
    return {
      name,
      machine: machinesById.get(machineId),
      reachableDependencies: computeReachable(name),
    };
  },
};

const querySource = readFileSync(process.argv[2], "utf8");
const execution = await graphql({
  schema,
  source: querySource,
  rootValue: resolverValue,
  variableValues: { startLanguage: "term" },
});

if (execution.errors && execution.errors.length > 0) {
  throw new Error(execution.errors.map((error) => error.message).join("\n"));
}

process.stdout.write(`${JSON.stringify(execution.data.language)}\n`);
