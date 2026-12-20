namespace inference_cuda_core;

import std;

fn warp_count(block_dim: i64) -> i64 {
    return block_dim / 32;
}
