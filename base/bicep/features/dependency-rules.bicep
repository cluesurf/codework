module summary './summary.bicep' = {
  name: 'build-summary-json'
  params: {
    inputFile: 'raw.csv'
  }
}

module report './report.bicep' = {
  name: 'build-report-html'
  dependsOn: [
    summary
  ]
  params: {
    summaryPath: summary.outputs.artifactPath
  }
}
