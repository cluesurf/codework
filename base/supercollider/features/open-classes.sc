+ Integer {
    isEvenNumber {
        ^(this % 2 == 0)
    }
}

// Usage after class library recompilation:
// [4.isEvenNumber, 7.isEvenNumber].postln; // [true, false]
