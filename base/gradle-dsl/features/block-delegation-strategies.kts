// Gradle Groovy DSL switches Closure.OWNER_FIRST vs Closure.DELEGATE_FIRST dynamically;
// Gradle Kotlin DSL binds the active receiver explicitly via lambdas with receiver.
enum class DelegationStrategy { OWNER_FIRST, DELEGATE_FIRST }

interface ScopeTarget {
    val label: String
}

class DelegateTarget : ScopeTarget {
    override val label = "delegate"
}

class OwnerHost : ScopeTarget {
    override val label = "owner"
    private val delegate = DelegateTarget()

    fun runBlock(strategy: DelegationStrategy, block: ScopeTarget.() -> String): String =
        when (strategy) {
            DelegationStrategy.OWNER_FIRST -> this.block()
            DelegationStrategy.DELEGATE_FIRST -> delegate.block()
        }
}

val host = OwnerHost()
val readLabel: ScopeTarget.() -> String = { label }
println(host.runBlock(DelegationStrategy.OWNER_FIRST, readLabel))
println(host.runBlock(DelegationStrategy.DELEGATE_FIRST, readLabel))
