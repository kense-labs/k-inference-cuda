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

    let b2 = inference_cuda::launch_kernel(a[..], b[..], 1, 32, 60000);
    assert(!b2.ok && b2.rc == 2);
    let b_short = [1.0];
    let b3 = inference_cuda::launch_kernel(a[..], b_short[..], 1, 32, 0);
    assert(!b3.ok && b3.rc == 3);
    assert(inference_cuda::cuda_diagnostic(0) == "ok");
    assert(inference_cuda::cuda_diagnostic(2) == "shared memory exceeds 49152 bytes");
    assert(inference_cuda::cuda_diagnostic(3) == "mismatched vector lengths");
    print("E2E OK");
}
