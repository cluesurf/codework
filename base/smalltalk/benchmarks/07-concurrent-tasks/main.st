Object subclass: NullTranscript [
    doesNotUnderstand: aMessage [
        ^self
    ]
]

Eval [
    | savedTranscript savedStdout |
    savedTranscript := Smalltalk at: #Transcript ifAbsent: [ nil ].
    savedStdout := Smalltalk at: #stdout ifAbsent: [ nil ].
    [
        savedTranscript notNil ifTrue: [
            Smalltalk at: #Transcript put: NullTranscript new.
        ].
        savedStdout notNil ifTrue: [
            Smalltalk at: #stdout put: (WriteStream on: String new).
        ].
        PackageLoader fileInPackage: 'Sockets'.
    ] ensure: [
        savedTranscript notNil ifTrue: [
            Smalltalk at: #Transcript put: savedTranscript.
        ].
        savedStdout notNil ifTrue: [
            Smalltalk at: #stdout put: savedStdout.
        ].
    ].
]

Object subclass: ConcurrentTasks [
    ConcurrentTasks class >> trim: aString [
        | len start end |
        len := aString size.
        start := 1.
        [ start <= len and: [ (aString at: start) value <= 32 ] ] whileTrue: [
            start := start + 1.
        ].
        end := len.
        [ end >= start and: [ (aString at: end) value <= 32 ] ] whileTrue: [
            end := end - 1.
        ].
        start > end ifTrue: [ ^'' ].
        ^aString copyFrom: start to: end
    ]

    ConcurrentTasks class >> parseInteger: aString [
        | len idx neg value ch |
        len := aString size.
        len = 0 ifTrue: [ ^nil ].
        idx := 1.
        neg := false.
        (aString at: 1) = $- ifTrue: [
            neg := true.
            idx := 2.
            idx > len ifTrue: [ ^nil ].
        ].
        value := 0.
        [ idx <= len ] whileTrue: [
            ch := (aString at: idx) value.
            (ch >= 48 and: [ ch <= 57 ]) ifFalse: [ ^nil ].
            value := value * 10 + (ch - 48).
            idx := idx + 1.
        ].
        neg ifTrue: [ value := value negated ].
        ^value
    ]

    ConcurrentTasks class >> percentEncode: aString [
        | hex out i ch safe |
        hex := '0123456789ABCDEF'.
        out := WriteStream on: (String new: aString size).
        i := 1.
        [ i <= aString size ] whileTrue: [
            ch := (aString at: i) value.
            safe := (ch >= 65 and: [ ch <= 90 ]) or: [
                (ch >= 97 and: [ ch <= 122 ]) or: [
                    (ch >= 48 and: [ ch <= 57 ]) or: [
                        ch = 45 or: [ ch = 95 or: [ ch = 46 or: [ ch = 126 ] ] ]
                    ]
                ]
            ].
            safe ifTrue: [
                out nextPut: (Character value: ch).
            ] ifFalse: [
                out nextPut: $%.
                out nextPut: (hex at: (ch bitShift: -4) + 1).
                out nextPut: (hex at: (ch bitAnd: 15) + 1).
            ].
            i := i + 1.
        ].
        ^out contents
    ]

    ConcurrentTasks class >> parseBaseUrl: aBaseUrl [
        | work slashIdx authority colonIdx host portStr port hostHeader |
        work := aBaseUrl.
        (work size >= 7 and: [ (work copyFrom: 1 to: 7) = 'http://' ]) ifTrue: [
            work := work copyFrom: 8 to: work size.
        ].
        slashIdx := work indexOf: $/ ifAbsent: [ work size + 1 ].
        authority := slashIdx > 1
            ifTrue: [ work copyFrom: 1 to: slashIdx - 1 ]
            ifFalse: [ '' ].
        colonIdx := authority indexOf: $: ifAbsent: [ 0 ].
        colonIdx > 0 ifTrue: [
            host := authority copyFrom: 1 to: colonIdx - 1.
            portStr := authority copyFrom: colonIdx + 1 to: authority size.
            port := self parseInteger: portStr.
            port isNil ifTrue: [ port := 80 ].
            hostHeader := authority.
        ] ifFalse: [
            host := authority.
            port := 80.
            hostHeader := host.
        ].
        ^Array with: host with: port with: hostHeader
    ]

    ConcurrentTasks class >> indexOfSub: aSub in: aString startingAt: startIdx [
        | subLen strLen limit i j matched |
        subLen := aSub size.
        strLen := aString size.
        subLen = 0 ifTrue: [ ^startIdx ].
        limit := strLen - subLen + 1.
        i := startIdx.
        [ i <= limit ] whileTrue: [
            j := 1.
            matched := true.
            [ j <= subLen and: [ matched ] ] whileTrue: [
                (aString at: i + j - 1) = (aSub at: j) ifFalse: [ matched := false ].
                j := j + 1.
            ].
            matched ifTrue: [ ^i ].
            i := i + 1.
        ].
        ^0
    ]

    ConcurrentTasks class >> lowercaseAscii: aString [
        | out i ch |
        out := String new: aString size.
        i := 1.
        [ i <= aString size ] whileTrue: [
            ch := (aString at: i) value.
            (ch >= 65 and: [ ch <= 90 ])
                ifTrue: [ out at: i put: (Character value: ch + 32) ]
                ifFalse: [ out at: i put: (Character value: ch) ].
            i := i + 1.
        ].
        ^out
    ]

    ConcurrentTasks class >> decodeChunked: aBody [
        | out pos len crlf sizeLine semi hexPart chunkSize i ch digit dataStart |
        out := WriteStream on: (String new: aBody size).
        pos := 1.
        len := aBody size.
        [ pos <= len ] whileTrue: [
            crlf := self indexOfSub: (String with: Character cr with: Character lf) in: aBody startingAt: pos.
            crlf = 0 ifTrue: [ ^nil ].
            sizeLine := aBody copyFrom: pos to: crlf - 1.
            semi := sizeLine indexOf: $; ifAbsent: [ sizeLine size + 1 ].
            hexPart := self trim: (semi > 1 ifTrue: [ sizeLine copyFrom: 1 to: semi - 1 ] ifFalse: [ '' ]).
            hexPart size = 0 ifTrue: [ ^nil ].
            chunkSize := 0.
            i := 1.
            [ i <= hexPart size ] whileTrue: [
                ch := (hexPart at: i) value.
                digit := nil.
                (ch >= 48 and: [ ch <= 57 ]) ifTrue: [ digit := ch - 48 ].
                (ch >= 65 and: [ ch <= 70 ]) ifTrue: [ digit := ch - 55 ].
                (ch >= 97 and: [ ch <= 102 ]) ifTrue: [ digit := ch - 87 ].
                digit isNil ifTrue: [ ^nil ].
                chunkSize := chunkSize * 16 + digit.
                i := i + 1.
            ].
            chunkSize = 0 ifTrue: [ ^out contents ].
            dataStart := crlf + 2.
            dataStart + chunkSize - 1 > len ifTrue: [ ^nil ].
            out nextPutAll: (aBody copyFrom: dataStart to: dataStart + chunkSize - 1).
            pos := dataStart + chunkSize.
            (pos + 1 <= len and: [ (aBody at: pos) = Character cr and: [ (aBody at: pos + 1) = Character lf ] ]) ifTrue: [
                pos := pos + 2.
            ].
        ].
        ^out contents
    ]

    ConcurrentTasks class >> parseHttpResponse: rawResp forJob: jobId [
        | crlfcrlf lflf hdrEnd bodyStart headers lowerHdr lineEnd statusLine sp1 sp2 statusCode body decoded trimmed val |
        crlfcrlf := String with: Character cr with: Character lf with: Character cr with: Character lf.
        hdrEnd := self indexOfSub: crlfcrlf in: rawResp startingAt: 1.
        hdrEnd > 0 ifTrue: [
            bodyStart := hdrEnd + 4.
        ] ifFalse: [
            lflf := String with: Character lf with: Character lf.
            hdrEnd := self indexOfSub: lflf in: rawResp startingAt: 1.
            hdrEnd = 0 ifTrue: [ ^Array with: jobId with: #timeout with: 0 ].
            bodyStart := hdrEnd + 2.
        ].

        headers := rawResp copyFrom: 1 to: hdrEnd - 1.
        lineEnd := headers indexOf: Character lf ifAbsent: [ headers size + 1 ].
        statusLine := lineEnd > 1 ifTrue: [ headers copyFrom: 1 to: lineEnd - 1 ] ifFalse: [ '' ].
        sp1 := statusLine indexOf: $  ifAbsent: [ 0 ].
        sp1 = 0 ifTrue: [ ^Array with: jobId with: #timeout with: 0 ].
        [ sp1 <= statusLine size and: [ (statusLine at: sp1) = $  ] ] whileTrue: [
            sp1 := sp1 + 1.
        ].
        sp2 := sp1.
        [ sp2 <= statusLine size and: [
            (statusLine at: sp2) value >= 48 and: [ (statusLine at: sp2) value <= 57 ]
        ] ] whileTrue: [
            sp2 := sp2 + 1.
        ].
        sp2 = sp1 ifTrue: [ ^Array with: jobId with: #timeout with: 0 ].
        statusCode := self parseInteger: (statusLine copyFrom: sp1 to: sp2 - 1).
        statusCode isNil ifTrue: [ ^Array with: jobId with: #timeout with: 0 ].

        statusCode ~= 200 ifTrue: [
            ^Array with: jobId with: #http_error with: statusCode
        ].

        body := bodyStart <= rawResp size
            ifTrue: [ rawResp copyFrom: bodyStart to: rawResp size ]
            ifFalse: [ '' ].
        lowerHdr := self lowercaseAscii: headers.
        ((self indexOfSub: 'transfer-encoding:' in: lowerHdr startingAt: 1) > 0 and: [
            (self indexOfSub: 'chunked' in: lowerHdr startingAt: 1) > 0
        ]) ifTrue: [
            decoded := self decodeChunked: body.
            decoded isNil ifTrue: [ ^Array with: jobId with: #timeout with: 0 ].
            body := decoded.
        ].

        trimmed := self trim: body.
        val := self parseInteger: trimmed.
        val isNil ifTrue: [ ^Array with: jobId with: #timeout with: 0 ].
        ^Array with: jobId with: #ok with: val
    ]

    ConcurrentTasks class >> executeJob: job hostAddr: hostAddr hostHeader: hostHeader port: port [
        | jobId timeoutMs timedOut completed sock sem result crlf req |
        jobId := job at: 1.
        timeoutMs := job at: 2.
        timedOut := false.
        completed := false.
        sock := nil.
        sem := Semaphore new.
        result := Array with: jobId with: #timeout with: 0.
        crlf := String with: Character cr with: Character lf.
        req := 'GET /job/', (self percentEncode: jobId), ' HTTP/1.1', crlf,
               'Host: ', hostHeader, crlf,
               'Connection: close', crlf, crlf.

        [
            (Delay forMilliseconds: timeoutMs) wait.
            completed ifFalse: [
                timedOut := true.
                sock notNil ifTrue: [ [ sock close ] on: Error do: [ :e | ] ].
                sem signal.
            ].
        ] fork.

        [
            [
                | rawResp |
                sock := Sockets.Socket remote: hostAddr port: port.
                timedOut ifTrue: [
                    [ sock close ] on: Error do: [ :e | ].
                ] ifFalse: [
                    sock nextPutAll: req; flush.
                    rawResp := sock upToEnd.
                    [ sock close ] on: Error do: [ :e | ].
                    timedOut ifFalse: [
                        result := self parseHttpResponse: rawResp forJob: jobId.
                    ].
                ].
            ] on: Error do: [ :ex |
                sock notNil ifTrue: [ [ sock close ] on: Error do: [ :e | ] ].
            ].
            completed := true.
            sem signal.
        ] fork.

        sem wait.
        ^result
    ]

    ConcurrentTasks class >> run [
        | args baseUrl jobsPath concurrency parsedUrl host port hostHeader stream content jobs len i lineStart lineEnd line trimmed sp jobId tms hostAddr results queueMutex nextIdx workerCount doneSem sorted completed failed checksum |
        args := Smalltalk arguments.
        args size < 3 ifTrue: [
            stderr nextPutAll: 'Usage: main.st <base_url> <jobs_file> <concurrency>'; nl; flush.
            ObjectMemory quit: 1.
        ].

        baseUrl := args at: 1.
        jobsPath := args at: 2.
        concurrency := (self parseInteger: (args at: 3)) max: 1.

        parsedUrl := self parseBaseUrl: baseUrl.
        host := parsedUrl at: 1.
        port := parsedUrl at: 2.
        hostHeader := parsedUrl at: 3.
        hostAddr := Sockets.SocketAddress byName: host.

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

            trimmed := self trim: line.
            (trimmed size > 0 and: [ (trimmed at: 1) ~= $# ]) ifTrue: [
                sp := 1.
                [ sp <= trimmed size and: [ (trimmed at: sp) value > 32 ] ] whileTrue: [ sp := sp + 1 ].
                jobId := trimmed copyFrom: 1 to: sp - 1.
                [ sp <= trimmed size and: [ (trimmed at: sp) value <= 32 ] ] whileTrue: [ sp := sp + 1 ].
                sp <= trimmed size ifTrue: [
                    tms := self parseInteger: (trimmed copyFrom: sp to: trimmed size).
                    tms notNil ifTrue: [
                        jobs add: (Array with: jobId with: tms).
                    ].
                ].
            ].
        ].

        results := Array new: jobs size.
        jobs size > 0 ifTrue: [
            queueMutex := Semaphore forMutualExclusion.
            nextIdx := 1.
            workerCount := concurrency min: jobs size.
            doneSem := Semaphore new.

            1 to: workerCount do: [ :w |
                [
                    | myIdx job res |
                    [
                        myIdx := nil.
                        queueMutex critical: [
                            nextIdx <= jobs size ifTrue: [
                                myIdx := nextIdx.
                                nextIdx := nextIdx + 1.
                            ].
                        ].
                        myIdx notNil
                    ] whileTrue: [
                        job := jobs at: myIdx.
                        res := self executeJob: job hostAddr: hostAddr hostHeader: hostHeader port: port.
                        results at: myIdx put: res.
                    ].
                    doneSem signal.
                ] fork.
            ].

            workerCount timesRepeat: [ doneSem wait ].
        ].

        sorted := SortedCollection sortBlock: [ :a :b | (a at: 1) <= (b at: 1) ].
        results do: [ :each | sorted add: each ].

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
    ConcurrentTasks run.
]
