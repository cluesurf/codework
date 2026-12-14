// Invokes nested test submodule independently of the main math module
module mathTest './math/test.bicep' = {
  name: 'math-test-deployment'
  params: {
    value: 6
  }
}

output squared int = mathTest.outputs.squared
