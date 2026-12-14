const semverPattern = /^\d+\.\d+\.\d+$/

export function matches(version) {
  return semverPattern.test(version)
}

export function VersionCheck({ version }) {
  return <span data-valid={matches(version)}>{version}</span>
}
