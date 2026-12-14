import x10.compiler.CUDA;
import x10.util.CUDAUtilities;

public class KernelLaunches {
    public static def scaleArray(hostData: Rail[Long], factor: Long) {
        val gpu = here.numChildren() > 0 ? here.child(0) : here;
        val devData = CUDAUtilities.makeGlobalRail[Long](gpu, hostData.size, hostData);
        finish async at (gpu) @CUDA {
            finish for (block in 0n..1n) async {
                clocked finish for (thread in 0n..3n) clocked async {
                    val globalId = (block * 4n + thread) as Long;
                    devData(globalId) *= factor;
                }
            }
        }
        finish Rail.asyncCopy(devData, 0, hostData, 0, hostData.size);
        CUDAUtilities.deleteGlobalRail(devData);
    }

    public static def main(args: Rail[String]) {
        val values = [1, 2, 3, 4, 5, 6, 7, 8];
        scaleArray(values, 3);
        Console.OUT.println(values);
    }
}
