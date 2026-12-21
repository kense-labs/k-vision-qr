namespace vision_qr_core;

import std;

inline fn xor_parity(bytes: const i64[:]) -> i64 {
    var p: i64 = 0;
    for i in 0..bytes.len { p = p ^ (bytes[i] & 255); }
    return p;
}
