access(all) contract MerkleVerify {
    access(all) view fun hashPair(left: [UInt8], right: [UInt8]): [UInt8] {
        var combined: [UInt8] = []
        combined.appendAll(left)
        combined.appendAll(right)
        return HashAlgorithm.SHA3_256.hash(combined)
    }

    access(all) view fun computeRoot(leaf: [UInt8], proof: [[UInt8]], index: UInt64): [UInt8] {
        var current = leaf
        var cursor = index
        for sibling in proof {
            if (cursor % 2) == 0 {
                current = self.hashPair(left: current, right: sibling)
            } else {
                current = self.hashPair(left: sibling, right: current)
            }
            cursor = cursor / 2
        }
        return current
    }

    access(all) view fun verify(expectedRoot: [UInt8], leaf: [UInt8], proof: [[UInt8]], index: UInt64): Bool {
        let computed = self.computeRoot(leaf: leaf, proof: proof, index: index)
        if computed.length != expectedRoot.length {
            return false
        }
        var position = 0
        while position < computed.length {
            if computed[position] != expectedRoot[position] {
                return false
            }
            position = position + 1
        }
        return true
    }
}
