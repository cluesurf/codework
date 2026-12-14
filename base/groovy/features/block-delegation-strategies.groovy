class DelegateTarget {
    String label = 'delegate'
}

class OwnerHost {
    String label = 'owner'

    String runBlock(int strategy) {
        Closure<String> block = { label }
        block.delegate = new DelegateTarget()
        block.resolveStrategy = strategy
        return block()
    }
}

def host = new OwnerHost()
assert host.runBlock(Closure.OWNER_FIRST) == 'owner'
assert host.runBlock(Closure.DELEGATE_FIRST) == 'delegate'
println([host.runBlock(Closure.OWNER_FIRST), host.runBlock(Closure.DELEGATE_FIRST)])
