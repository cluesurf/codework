import java.lang.System
import java.lang.ref.WeakReference

struct ChainNode[r] {
    label: String,
    mut next: Option[ChainNode[r]]
}

def makeOrphanCycle(rc: Region[r]): WeakReference \ {r, IO} =
    let orphanA = new ChainNode @ rc { label = "a", next = None };
    let orphanB = new ChainNode @ rc { label = "b", next = Some(orphanA) };
    orphanA->next = Some(orphanB);
    new WeakReference(orphanA)

def main(): Unit \ IO =
    region rc {
        let tail = new ChainNode @ rc { label = "tail", next = None };
        let middle = new ChainNode @ rc { label = "middle", next = Some(tail) };
        let head = new ChainNode @ rc { label = "head", next = Some(middle) };
        let weakOrphan = makeOrphanCycle(rc);
        System.gc();
        let tailLabel = head->next |> Option.flatMap(m -> m->next) |> Option.map(t -> t->label);
        println((tailLabel, Object.isNull(weakOrphan.get())))
    }
