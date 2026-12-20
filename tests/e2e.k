import std;
import vision_qr from "..";

fn main() {
    let data = [65, 66, 67]; // 65^66^67 = 64
    let r = vision_qr::decode_qr(1, 21, 3, data[..], 64);
    assert(r.ok && r.version == 1 && r.payload_len == 3 && r.checksum == 64);

    let bad = vision_qr::decode_qr(1, 21, 2, data[..], 64);
    assert(!bad.ok && bad.rc == 2);
    assert(vision_qr::qr_diagnostic(bad.rc) == "missing required 3 QR finder patterns");

    let b1 = vision_qr::decode_qr(0, 21, 3, data[..], 64);
    assert(!b1.ok && b1.rc == 1);
    let b3 = vision_qr::decode_qr(1, 21, 3, data[..], 65);
    assert(!b3.ok && b3.rc == 3);
    assert(vision_qr::qr_diagnostic(0) == "ok");
    assert(vision_qr::qr_diagnostic(1) == "invalid QR version (1..4) or grid size mismatch");
    assert(vision_qr::qr_diagnostic(3) == "QR payload parity mismatch");
    print("E2E OK");
}
