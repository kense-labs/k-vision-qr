namespace vision_qr;

import std;
import .internal.vision_qr_core;

struct QrDecode {
    ok:          bool = false,
    rc:          i64  = 0,
    version:     i64  = 0,
    payload_len: i64  = 0,
    checksum:    i64  = 0,
}

inline fn qr_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid QR version (1..4) or grid size mismatch"; }
    if rc == 2 { return "missing required 3 QR finder patterns"; }
    return "QR payload parity mismatch";
}

inline fn decode_qr(version: i64, grid_size: i64, finder_count: i64, payload: const i64[:], expected_xor: i64) -> QrDecode {
    if version < 1 || version > 4 || grid_size != (17 + 4 * version) {
        return QrDecode { ok: false, rc: 1, .. };
    }
    if finder_count != 3 {
        return QrDecode { ok: false, rc: 2, .. };
    }
    let cs = vision_qr_core::xor_parity(payload);
    if cs != (expected_xor & 255) {
        return QrDecode { ok: false, rc: 3, version: version, checksum: cs, .. };
    }
    return QrDecode { ok: true, rc: 0, version: version, payload_len: payload.len, checksum: cs };
}
