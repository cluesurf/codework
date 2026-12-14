nextflow.enable.dsl = 2
import java.lang.ref.WeakReference

workflow {
    def tail = [name: 'tail', next: null]
    def middle = [name: 'middle', next: tail]
    def head = [name: 'head', next: middle]
    def orphanA = [name: 'orphanA', peer: null]
    def orphanB = [name: 'orphanB', peer: orphanA]
    orphanA.peer = orphanB
    def weakRef = new WeakReference(orphanA)
    orphanA = null
    orphanB = null
    System.gc()
    println "head=${head.next.next.name}, orphanAlive=${weakRef.get() != null}"
}
