-- Compile into a portable FlatCurry (.fcy) and Prolog VM saved state with PAKCS:
--   pakcs :l BytecodeVirtualMachine :save :q
-- Execute the compiled VM bytecode artifact:
--   ./BytecodeVirtualMachine
module BytecodeVirtualMachine (main) where

main :: IO ()
main = putStrLn "Hello, Ada!"
