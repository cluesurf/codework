// Live on-the-fly shred replacement in ChucK VM
// worker_v1.ck adds 1 per step; worker_v2.ck adds 10 per step on shared state
public class SharedState {
    static int count;
}
5 => SharedState.count;

Machine.add(me.dir() + "worker_v1.ck") => int shredId;
10::ms => now;
Machine.replace(shredId, me.dir() + "worker_v2.ck");
10::ms => now;
<<< SharedState.count >>>;
