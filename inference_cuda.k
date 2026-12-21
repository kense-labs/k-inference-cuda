namespace inference_cuda;

import std;
import .internal.inference_cuda_core;

struct LaunchReceipt {
    ok:              bool = false,
    rc:              i64  = 0,
    warps_per_block: i64  = 0,
    total_threads:   i64  = 0,
    dot_result:      f64  = 0.0,
}

inline fn cuda_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid block_dim (multiple of 32 in 32..1024) or grid_dim"; }
    if rc == 2 { return "shared memory exceeds 49152 bytes"; }
    return "mismatched vector lengths";
}

inline fn launch_kernel(a: const f64[:], b: const f64[:], grid_dim: i64, block_dim: i64, smem_bytes: i64) -> LaunchReceipt {
    if block_dim < 32 || block_dim > 1024 || (block_dim % 32) != 0 || grid_dim < 1 {
        return LaunchReceipt { ok: false, rc: 1, .. };
    }
    if smem_bytes < 0 || smem_bytes > 49152 {
        return LaunchReceipt { ok: false, rc: 2, .. };
    }
    if a.len < 1 || b.len != a.len {
        return LaunchReceipt { ok: false, rc: 3, .. };
    }
    var dot = 0.0;
    for i in 0..a.len { dot += a[i] * b[i]; }
    return LaunchReceipt {
        ok:              true,
        rc:              0,
        warps_per_block: inference_cuda_core::warp_count(block_dim),
        total_threads:   grid_dim * block_dim,
        dot_result:      dot,
    };
}
