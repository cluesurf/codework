param version string = '1.0.0'

var compileStage = {
  stage: 'compile'
  dependsOn: []
  inputs: [
    'src/main.c'
    'src/settings.h'
  ]
  outputs: [
    'build/app.bin'
  ]
  command: 'cc -O2 -o build/app.bin src/main.c'
}

var testStage = {
  stage: 'test'
  dependsOn: [
    compileStage.stage
  ]
  inputs: concat(compileStage.outputs, [
    'tests/suite.json'
  ])
  outputs: [
    'build/test-report.json'
  ]
  command: './build/app.bin --self-test tests/suite.json > build/test-report.json'
}

var packageStage = {
  stage: 'package'
  dependsOn: [
    compileStage.stage
    testStage.stage
  ]
  inputs: concat(compileStage.outputs, testStage.outputs)
  outputs: [
    'dist/service-${version}.tar.gz'
  ]
  command: 'tar -czf dist/service-${version}.tar.gz build/app.bin build/test-report.json'
}

output dag object = {
  order: [
    compileStage.stage
    testStage.stage
    packageStage.stage
  ]
  stages: {
    compile: compileStage
    test: testStage
    package: packageStage
  }
}
