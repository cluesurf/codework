Object subclass: WordFrequency [
    WordFrequency class >> countText: content topN: topN [
        | len counts total buf bufCap bufLen newBuf i b word prev sorted limit top idx |
        counts := Dictionary new.
        total := 0.
        bufCap := 64.
        buf := String new: bufCap.
        bufLen := 0.
        len := content size.
        i := 1.

        [ i <= len ] whileTrue: [
            b := (content at: i) value.
            (b >= 65 and: [ b <= 90 ]) ifTrue: [
                bufLen = bufCap ifTrue: [
                    bufCap := bufCap * 2.
                    newBuf := String new: bufCap.
                    newBuf replaceFrom: 1 to: bufLen with: buf startingAt: 1.
                    buf := newBuf.
                ].
                bufLen := bufLen + 1.
                buf at: bufLen put: (Character value: b + 32).
            ] ifFalse: [
                (b >= 97 and: [ b <= 122 ]) ifTrue: [
                    bufLen = bufCap ifTrue: [
                        bufCap := bufCap * 2.
                        newBuf := String new: bufCap.
                        newBuf replaceFrom: 1 to: bufLen with: buf startingAt: 1.
                        buf := newBuf.
                    ].
                    bufLen := bufLen + 1.
                    buf at: bufLen put: (Character value: b).
                ] ifFalse: [
                    bufLen > 0 ifTrue: [
                        word := buf copyFrom: 1 to: bufLen.
                        bufLen := 0.
                        prev := counts at: word ifAbsent: [ 0 ].
                        counts at: word put: prev + 1.
                        total := total + 1.
                    ].
                ].
            ].
            i := i + 1.
        ].

        bufLen > 0 ifTrue: [
            word := buf copyFrom: 1 to: bufLen.
            prev := counts at: word ifAbsent: [ 0 ].
            counts at: word put: prev + 1.
            total := total + 1.
        ].

        sorted := SortedCollection sortBlock: [ :a :b |
            a value = b value
                ifTrue: [ a key <= b key ]
                ifFalse: [ a value > b value ]
        ].
        counts associationsDo: [ :each | sorted add: each ].

        limit := topN min: sorted size.
        top := OrderedCollection new.
        idx := 1.
        [ idx <= limit ] whileTrue: [
            top add: (sorted at: idx).
            idx := idx + 1.
        ].

        ^Array with: top with: total with: counts size
    ]
]
