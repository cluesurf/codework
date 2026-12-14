Object subclass: ImageProcessing [
    ImageProcessing class >> parseInteger: aString [
        | value idx len ch |
        len := aString size.
        value := 0.
        idx := 1.
        [ idx <= len ] whileTrue: [
            ch := (aString at: idx) value.
            (ch >= 48 and: [ ch <= 57 ]) ifTrue: [
                value := value * 10 + (ch - 48).
            ].
            idx := idx + 1.
        ].
        ^value
    ]

    ImageProcessing class >> clampInt: aVal min: aLo max: aHi [
        aVal < aLo ifTrue: [ ^aLo ].
        aVal > aHi ifTrue: [ ^aHi ].
        ^aVal
    ]

    ImageProcessing class >> formatFixed4: aFloat [
        | scale scaled intPart fracPart fracStr |
        scale := 10000.
        scaled := (aFloat * 10000.0 + 0.5) truncated.
        intPart := scaled // scale.
        fracPart := scaled \\ scale.
        fracStr := fracPart printString.
        [ fracStr size < 4 ] whileTrue: [
            fracStr := '0', fracStr.
        ].
        ^intPart printString, '.', fracStr
    ]

    ImageProcessing class >> parseP6Header: content [
        | len i tokens b start inW inH maxVal |
        len := content size.
        i := 1.
        tokens := OrderedCollection new.
        [ tokens size < 4 and: [ i <= len ] ] whileTrue: [
            [ i <= len and: [
                b := (content at: i) value.
                b = 32 or: [ b = 9 or: [ b = 10 or: [ b = 13 ] ] ]
            ] ] whileTrue: [ i := i + 1 ].
            (i <= len and: [ (content at: i) value = 35 ]) ifTrue: [
                [ i <= len and: [ (content at: i) value ~= 10 ] ] whileTrue: [ i := i + 1 ].
            ] ifFalse: [
                start := i.
                [ i <= len and: [
                    b := (content at: i) value.
                    b ~= 32 and: [ b ~= 9 and: [ b ~= 10 and: [ b ~= 13 and: [ b ~= 35 ] ] ] ]
                ] ] whileTrue: [ i := i + 1 ].
                i > start ifTrue: [
                    tokens add: (content copyFrom: start to: i - 1).
                ].
            ].
        ].
        (tokens size < 4 or: [ (tokens at: 1) ~= 'P6' ]) ifTrue: [
            stderr nextPutAll: 'Invalid P6 PPM header'; nl; flush.
            ObjectMemory quit: 1.
        ].
        inW := self parseInteger: (tokens at: 2).
        inH := self parseInteger: (tokens at: 3).
        maxVal := self parseInteger: (tokens at: 4).
        maxVal ~= 255 ifTrue: [
            stderr nextPutAll: 'Unsupported maxval'; nl; flush.
            ObjectMemory quit: 1.
        ].
        ^Array with: inW with: inH with: i + 1
    ]

    ImageProcessing class >> run [
        | args inputPath outputPath outW outH inStream raw header inW inH dataOffset inCount gray i p r g b resized dy sy y0 y1 fy dx sx x0 x1 fx y0Row y1Row v00 v10 v01 v11 weights blurred y x acc ky syi wy srcRow kx sxi edges minV maxV ym1 y0Off yp1 xm1 xp1 gx gy mag outPixels span scaled px minU8 maxU8 sumU8 headerStr outStream meanVal |
        args := Smalltalk arguments.
        args size < 4 ifTrue: [
            stderr nextPutAll: 'Usage: main.st <input_ppm> <output_pgm> <out_width> <out_height> [workers]'; nl; flush.
            ObjectMemory quit: 1.
        ].

        inputPath := args at: 1.
        outputPath := args at: 2.
        outW := self parseInteger: (args at: 3).
        outH := self parseInteger: (args at: 4).

        inStream := FileStream open: inputPath mode: FileStream read.
        raw := inStream contents.
        inStream close.

        header := self parseP6Header: raw.
        inW := header at: 1.
        inH := header at: 2.
        dataOffset := header at: 3.
        inCount := inW * inH.

        gray := Array new: inCount.
        i := 0.
        [ i < inCount ] whileTrue: [
            p := dataOffset + (i * 3).
            r := (raw at: p) value asFloat.
            g := (raw at: p + 1) value asFloat.
            b := (raw at: p + 2) value asFloat.
            gray at: i + 1 put: 0.299 * r + (0.587 * g) + (0.114 * b).
            i := i + 1.
        ].

        resized := Array new: outW * outH.
        dy := 0.
        [ dy < outH ] whileTrue: [
            sy := outH > 1
                ifTrue: [ (dy asFloat) * ((inH - 1) asFloat) / ((outH - 1) asFloat) ]
                ifFalse: [ 0.0 ].
            y0 := sy truncated.
            y1 := (y0 + 1) min: (inH - 1).
            fy := sy - (y0 asFloat).
            y0Row := y0 * inW + 1.
            y1Row := y1 * inW + 1.
            dx := 0.
            [ dx < outW ] whileTrue: [
                sx := outW > 1
                    ifTrue: [ (dx asFloat) * ((inW - 1) asFloat) / ((outW - 1) asFloat) ]
                    ifFalse: [ 0.0 ].
                x0 := sx truncated.
                x1 := (x0 + 1) min: (inW - 1).
                fx := sx - (x0 asFloat).
                v00 := gray at: y0Row + x0.
                v10 := gray at: y0Row + x1.
                v01 := gray at: y1Row + x0.
                v11 := gray at: y1Row + x1.
                resized
                    at: dy * outW + dx + 1
                    put: ((1.0 - fx) * (1.0 - fy) * v00)
                        + (fx * (1.0 - fy) * v10)
                        + ((1.0 - fx) * fy * v01)
                        + (fx * fy * v11).
                dx := dx + 1.
            ].
            dy := dy + 1.
        ].

        weights := #(1.0 4.0 6.0 4.0 1.0).
        blurred := Array new: outW * outH.
        y := 0.
        [ y < outH ] whileTrue: [
            x := 0.
            [ x < outW ] whileTrue: [
                acc := 0.0.
                ky := -2.
                [ ky <= 2 ] whileTrue: [
                    syi := self clampInt: y + ky min: 0 max: outH - 1.
                    wy := weights at: ky + 3.
                    srcRow := syi * outW + 1.
                    kx := -2.
                    [ kx <= 2 ] whileTrue: [
                        sxi := self clampInt: x + kx min: 0 max: outW - 1.
                        acc := acc + ((resized at: srcRow + sxi) * wy * (weights at: kx + 3)).
                        kx := kx + 1.
                    ].
                    ky := ky + 1.
                ].
                blurred at: y * outW + x + 1 put: acc / 256.0.
                x := x + 1.
            ].
            y := y + 1.
        ].

        edges := Array new: outW * outH.
        minV := nil.
        maxV := nil.
        y := 0.
        [ y < outH ] whileTrue: [
            ym1 := (self clampInt: y - 1 min: 0 max: outH - 1) * outW + 1.
            y0Off := y * outW + 1.
            yp1 := (self clampInt: y + 1 min: 0 max: outH - 1) * outW + 1.
            x := 0.
            [ x < outW ] whileTrue: [
                xm1 := self clampInt: x - 1 min: 0 max: outW - 1.
                xp1 := self clampInt: x + 1 min: 0 max: outW - 1.
                gx := (blurred at: ym1 + xm1) negated + (blurred at: ym1 + xp1)
                    - (2.0 * (blurred at: y0Off + xm1)) + (2.0 * (blurred at: y0Off + xp1))
                    - (blurred at: yp1 + xm1) + (blurred at: yp1 + xp1).
                gy := (blurred at: ym1 + xm1) negated - (2.0 * (blurred at: ym1 + x)) - (blurred at: ym1 + xp1)
                    + (blurred at: yp1 + xm1) + (2.0 * (blurred at: yp1 + x)) + (blurred at: yp1 + xp1).
                mag := (gx * gx + (gy * gy)) sqrt.
                edges at: y * outW + x + 1 put: mag.
                (minV isNil or: [ mag < minV ]) ifTrue: [ minV := mag ].
                (maxV isNil or: [ mag > maxV ]) ifTrue: [ maxV := mag ].
                x := x + 1.
            ].
            y := y + 1.
        ].

        outPixels := String new: outW * outH.
        span := maxV - minV.
        minU8 := 255.
        maxU8 := 0.
        sumU8 := 0.
        i := 1.
        [ i <= (outW * outH) ] whileTrue: [
            span < 1.0e-12 ifTrue: [
                px := 0.
            ] ifFalse: [
                scaled := (((edges at: i) - minV) * 255.0 / span + 0.5) truncated.
                px := self clampInt: scaled min: 0 max: 255.
            ].
            outPixels at: i put: (Character value: px).
            px < minU8 ifTrue: [ minU8 := px ].
            px > maxU8 ifTrue: [ maxU8 := px ].
            sumU8 := sumU8 + px.
            i := i + 1.
        ].

        headerStr := 'P5', (String with: Character lf),
            outW printString, ' ', outH printString, (String with: Character lf),
            '255', (String with: Character lf).
        outStream := FileStream open: outputPath mode: FileStream write.
        outStream nextPutAll: headerStr; nextPutAll: outPixels; flush; close.

        meanVal := (sumU8 asFloat) / ((outW * outH) asFloat).
        stdout
            nextPutAll: 'dimensions ';
            print: outW;
            nextPut: $x;
            print: outH;
            nextPutAll: ' min ';
            print: minU8;
            nextPutAll: ' max ';
            print: maxU8;
            nextPutAll: ' mean ';
            nextPutAll: (self formatFixed4: meanVal);
            nextPutAll: ' sum ';
            print: sumU8;
            nl;
            flush.
    ]
]

Eval [
    ImageProcessing run.
]
