import std;
import math;
import inference_cuda from "..";

fn main() {
    let a = [1.0, 2.0, 3.0];
    let b = [4.0, 5.0, 6.0];
    let r = inference_cuda::launch_kernel(a[..], b[..], 2, 128, 4096);
    assert(r.ok && r.warps_per_block == 4 && r.total_threads == 256 && abs(r.dot_result - 32.0) < 1.0e-12);

    let bad = inference_cuda::launch_kernel(a[..], b[..], 1, 50, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(inference_cuda::cuda_diagnostic(bad.rc) == "invalid block_dim (multiple of 32 in 32..1024) or grid_dim");
    print("E2E OK");
}
