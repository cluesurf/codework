⍝ ⎕DR selects exact internal numeric representations (83=Int8, 323=Int32, 645=Float64).
small ← 83 ⎕DR 127
port ← 323 ⎕DR 65535
counter ← 645 ⎕DR 1000000000000

repCodes ← (⎕DR small) (⎕DR port) (⎕DR counter)   ⍝ 83 323 645
