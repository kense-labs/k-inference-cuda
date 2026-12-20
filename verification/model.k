import std;
import math;
import inference_cuda from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let bds = [16, 32, 48, 1024, 1056];
    let a = [2.0, 3.0];
    let b = [4.0, 5.0];
    for bi in 0..5 {
        let bd = bds[bi];
        for sm_ok in 0..2 {
            let sm = if sm_ok == 1 { 8192 } else { 65536 };
            let res = inference_cuda::launch_kernel(a[..], b[..], 2, bd, sm);
            let expected = bd >= 32 && bd <= 1024 && (bd % 32) == 0 && sm_ok == 1;
            let post = if expected {
                res.rc == 0 && res.warps_per_block == bd / 32 && abs(res.dot_result - 23.0) < 1.0e-12
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
