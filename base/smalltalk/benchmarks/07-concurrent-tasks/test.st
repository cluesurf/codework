Eval [
    FileStream fileIn: 'code.st'.
]

Object subclass: ConcurrentTasksCli [
    ConcurrentTasksCli class >> run [
        | args baseUrl jobsPath concurrency stream content jobs len i lineStart lineEnd line trimmed sp jobId tms sorted completed failed checksum |
        args := Smalltalk arguments.
        args size < 3 ifTrue: [
            stderr nextPutAll: 'Usage: test.st <base_url> <jobs_file> <concurrency>'; nl; flush.
            ObjectMemory quit: 1.
        ].

        baseUrl := args at: 1.
        jobsPath := args at: 2.
        concurrency := (ConcurrentTasks parseInteger: (args at: 3)) max: 1.

        stream := FileStream open: jobsPath mode: FileStream read.
        content := stream contents.
        stream close.

        jobs := OrderedCollection new.
        len := content size.
        i := 1.
        [ i <= len ] whileTrue: [
            lineStart := i.
            [ i <= len and: [ (content at: i) ~= Character lf ] ] whileTrue: [ i := i + 1 ].
            lineEnd := i - 1.
            (lineEnd >= lineStart and: [ (content at: lineEnd) = Character cr ]) ifTrue: [
                lineEnd := lineEnd - 1.
            ].
            line := lineEnd >= lineStart
                ifTrue: [ content copyFrom: lineStart to: lineEnd ]
                ifFalse: [ '' ].
            i := i + 1.

            trimmed := ConcurrentTasks trim: line.
            (trimmed size > 0 and: [ (trimmed at: 1) ~= $# ]) ifTrue: [
                sp := 1.
                [ sp <= trimmed size and: [ (trimmed at: sp) value > 32 ] ] whileTrue: [ sp := sp + 1 ].
                jobId := trimmed copyFrom: 1 to: sp - 1.
                [ sp <= trimmed size and: [ (trimmed at: sp) value <= 32 ] ] whileTrue: [ sp := sp + 1 ].
                sp <= trimmed size ifTrue: [
                    tms := ConcurrentTasks parseInteger: (trimmed copyFrom: sp to: trimmed size).
                    tms notNil ifTrue: [
                        jobs add: (Array with: jobId with: tms).
                    ].
                ].
            ].
        ].

        sorted := ConcurrentTasks executeBatchBaseUrl: baseUrl jobs: jobs concurrency: concurrency.

        completed := 0.
        failed := 0.
        checksum := 0.
        sorted do: [ :res |
            | id kind detail |
            id := res at: 1.
            kind := res at: 2.
            detail := res at: 3.
            kind = #ok ifTrue: [
                completed := completed + 1.
                checksum := checksum + detail.
                stdout nextPutAll: id; nextPutAll: ' ok '; print: detail; nl.
            ] ifFalse: [
                failed := failed + 1.
                kind = #http_error ifTrue: [
                    stdout nextPutAll: id; nextPutAll: ' http_error '; print: detail; nl.
                ] ifFalse: [
                    stdout nextPutAll: id; nextPutAll: ' timeout'; nl.
                ].
            ].
        ].

        stdout
            nextPutAll: 'completed ';
            print: completed;
            nextPutAll: ' failed ';
            print: failed;
            nextPutAll: ' checksum ';
            print: checksum;
            nl;
            flush.
    ]
]

Eval [
    ConcurrentTasksCli run.
]
