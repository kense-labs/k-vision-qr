import std;
import vision_qr from "..";

fn main() {
    let data = [65, 66, 67]; // 65^66^67 = 64
    let r = vision_qr::decode_qr(1, 21, 3, data[..], 64);
    assert(r.ok && r.version == 1 && r.payload_len == 3 && r.checksum == 64);

    let bad = vision_qr::decode_qr(1, 21, 2, data[..], 64);
    assert(!bad.ok && bad.rc == 2);
    assert(vision_qr::qr_diagnostic(bad.rc) == "missing required 3 QR finder patterns");
    print("E2E OK");
}
