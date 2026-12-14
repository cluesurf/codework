let Stage =
      { name : Text
      , dependsOn : List Text
      , inputs : List Text
      , outputs : List Text
      , command : Text
      }

let compileStage
    : Stage
    = { name = "compile"
      , dependsOn = [] : List Text
      , inputs = [ "src/main.c", "src/config.h" ]
      , outputs = [ "build/app.bin" ]
      , command = "cc -O2 -o build/app.bin src/main.c"
      }

let testStage
    : Stage
    = { name = "test"
      , dependsOn = [ compileStage.name ]
      , inputs = compileStage.outputs # [ "tests/suite.json" ]
      , outputs = [ "build/test-report.json" ]
      , command = "./build/app.bin --self-test tests/suite.json > build/test-report.json"
      }

let packageStage
    : Stage
    = { name = "package"
      , dependsOn = [ compileStage.name, testStage.name ]
      , inputs = compileStage.outputs # testStage.outputs
      , outputs = [ "dist/service-1.0.0.tar.gz" ]
      , command = "tar -czf dist/service-1.0.0.tar.gz build/app.bin build/test-report.json"
      }

let pipeline = [ compileStage, testStage, packageStage ]

let executionOrder
    : List Text
    = List/fold
        Stage
        pipeline
        (List Text)
        (\(stage : Stage) -> \(acc : List Text) -> [ stage.name ] # acc)
        ([] : List Text)

in  { Stage
    , stages = { compile = compileStage, test = testStage, package = packageStage }
    , pipeline
    , executionOrder
    }
