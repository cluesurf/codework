import sys.thread.Lock;
import sys.thread.Thread;

class Main {
    static function sumSlice(items:Array<Int>):Int {
        var total = 0;
        for (value in items) {
            total += value;
        }
        return total;
    }

    static function threadedSum(left:Array<Int>, right:Array<Int>):Int {
        final slots = [0, 0];
        final done = new Lock();
        Thread.create(() -> {
            slots[0] = sumSlice(left);
            done.release();
        });
        Thread.create(() -> {
            slots[1] = sumSlice(right);
            done.release();
        });
        done.wait();
        done.wait();
        return slots[0] + slots[1];
    }

    static function main() {
        trace(threadedSum([1, 2, 3], [4, 5, 6]));
    }
}
